const { executeQuery } = require('../database');

function query(sql, parameters = [], connection) {
  return executeQuery(sql, parameters, { connection });
}

async function lockSubmissionScope(journeyId, travellerId, connection) {
  const rows = await query(
    `SELECT j.id, j.traveller_id, j.status
       FROM journeys j
      WHERE j.id = ? AND j.traveller_id = ?
        AND j.status IN ('active', 'paused')
        AND EXISTS (
          SELECT 1 FROM journey_sharing_consents c
           WHERE c.journey_id = j.id AND c.permission_type = 'live_location'
             AND c.revoked_at IS NULL
        )
      LIMIT 1 FOR UPDATE`,
    [journeyId, travellerId], connection,
  );
  return rows[0] ?? null;
}

async function upsertLatest(journeyId, input, connection) {
  return query(
    `INSERT INTO journey_locations
       (journey_id, latitude, longitude, accuracy_metres, observed_at, received_at)
     VALUES (?, ?, ?, ?, ?, UTC_TIMESTAMP(6))
     ON DUPLICATE KEY UPDATE
       latitude = IF(VALUES(observed_at) >= observed_at, VALUES(latitude), latitude),
       longitude = IF(VALUES(observed_at) >= observed_at, VALUES(longitude), longitude),
       accuracy_metres = IF(VALUES(observed_at) >= observed_at, VALUES(accuracy_metres), accuracy_metres),
       received_at = IF(VALUES(observed_at) >= observed_at, UTC_TIMESTAMP(6), received_at),
       observed_at = GREATEST(observed_at, VALUES(observed_at))`,
    [journeyId, input.latitude, input.longitude, input.accuracyMetres, input.observedAt],
    connection,
  );
}

async function findForTraveller(journeyId, travellerId, connection) {
  const rows = await query(
    `SELECT j.id AS journey_id, jl.latitude, jl.longitude, jl.accuracy_metres,
            jl.observed_at, jl.received_at
       FROM journey_locations jl
       JOIN journeys j ON j.id = jl.journey_id
      WHERE jl.journey_id = ? AND j.traveller_id = ?
      LIMIT 1`,
    [journeyId, travellerId], connection,
  );
  return rows[0] ?? null;
}

async function findAuthorizedCurrent(travellerId, caretakerId, connection) {
  const rows = await query(
    `SELECT j.id AS journey_id, jl.latitude, jl.longitude, jl.accuracy_metres,
            jl.observed_at, jl.received_at
       FROM journeys j
       JOIN traveller_caretaker_links l
         ON l.traveller_id = j.traveller_id AND l.caretaker_id = ? AND l.active = TRUE
       JOIN journey_sharing_consents c
         ON c.journey_id = j.id AND c.traveller_caretaker_link_id = l.id
        AND c.permission_type = 'live_location' AND c.revoked_at IS NULL
       LEFT JOIN journey_locations jl ON jl.journey_id = j.id
      WHERE j.traveller_id = ? AND j.status IN ('active', 'paused')
      LIMIT 1`,
    [caretakerId, travellerId], connection,
  );
  return rows[0] ?? null;
}

function deleteJourney(journeyId, connection) {
  return query('DELETE FROM journey_locations WHERE journey_id = ?', [journeyId], connection);
}

function deleteWithoutConsentForLink(linkId, connection) {
  return query(
    `DELETE jl FROM journey_locations jl
      JOIN journeys j ON j.id = jl.journey_id
     WHERE EXISTS (
       SELECT 1 FROM journey_sharing_consents oldc
        WHERE oldc.journey_id = j.id AND oldc.traveller_caretaker_link_id = ?
          AND oldc.permission_type = 'live_location'
     ) AND NOT EXISTS (
       SELECT 1 FROM journey_sharing_consents activec
        WHERE activec.journey_id = j.id AND activec.permission_type = 'live_location'
          AND activec.revoked_at IS NULL
     )`,
    [linkId], connection,
  );
}

module.exports = {
  deleteJourney, deleteWithoutConsentForLink, findAuthorizedCurrent,
  findForTraveller, lockSubmissionScope, upsertLatest,
};
