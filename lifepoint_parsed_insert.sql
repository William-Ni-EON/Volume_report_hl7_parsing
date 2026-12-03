-- Query ID: 01c6755c-020a-a9f1-0003-9be30125078e
-- Run by WILLIAMNI on 2026-08-17 14:48:42 PDT, 17,962,040 rows inserted
-- This is the CURRENT load: it ran right after TRUNCATE TABLE (14:47:22), replacing the
-- earlier 14:35 load (01c6754f-020a-a9f1-0003-9be3012505ea), which matched your version.
-- Key change vs. your version: base_cte strips the '-yearly-N' suffix from index_name.
INSERT INTO EHRHUB.LIFEPOINT.LIFEPOINT_PARSED (
  message_id, timestamp, facility_code, procedure_code, procedure_name,
  department_code, mrn, ordering_provider_npi, ordering_provider_first_name,
  ordering_provider_last_name, visit_patient_class, exam_id, date_performed
)
WITH base_cte AS (
  SELECT
    *,
    REGEXP_REPLACE(index_name, '-yearly-\\d+$', '') AS base_index_name
  FROM EHRHUB.LIFEPOINT.HL7_MESSAGES
),
facility_cte AS (
  SELECT
    message_id,
    timestamp,
    CASE
      WHEN base_index_name = 'lpnt-clintonmemorial' AND pv1_1_3_4_1_1 IN ('CLARK MEMORIAL SELLERSBURG', 'HUNTER STATION') THEN 'hunterstation'
      WHEN base_index_name = 'lpnt-conemaugh' AND msh_1_3_1_1_1 = '16912' THEN 'miners'
      WHEN base_index_name = 'lpnt-conemaugh' AND msh_1_3_1_1_1 = '16911' THEN 'meyersdale'
      WHEN base_index_name = 'lpnt-conemaugh' AND msh_1_3_1_1_1 = '16555' THEN 'nason'
      WHEN base_index_name = 'lpnt-conemaugh' AND msh_1_3_1_1_1 = '16910' THEN 'memorial'
      WHEN base_index_name = 'lpnt-namcandshoalsrcch' AND msh_1_4_1_1_1 = 'ECM' THEN 'northalabamamedicalcenter'
      WHEN base_index_name = 'clarkmemorialhospital' AND pv1_1_3_4_1_1 IN ('CLARK MEMORIAL HOSPITAL', 'CLARK MEMORIAL HEALTH', 'CMH') THEN 'clarkmemorial'
      WHEN base_index_name = 'lpnt-starrregionalmc' AND msh_1_4_1_1_1 = 'ETOWAH' THEN 'etowah'
      WHEN base_index_name = 'lpnt-starrregionalmc' AND msh_1_4_1_1_1 = 'ATHENS' THEN 'athens'
      WHEN base_index_name = 'lpnt-namcandshoalsrcch' AND msh_1_4_1_1_1 = 'SHO' THEN 'shoalashospital'
      WHEN base_index_name = 'lpnt-clintonmemorial' AND pv1_1_3_1_1_1 = 'SPC' THEN 'sportscenter'
      WHEN base_index_name = 'westernplainsmedicalcomplex' THEN 'westernplains'
      WHEN base_index_name = 'lpnt-parisrcch' THEN 'parisregional'
      WHEN base_index_name = 'lpnt-springviewhospital' THEN 'springview'
      WHEN base_index_name = 'lpnt-strhswinchester' THEN 'winchester'
      WHEN base_index_name = 'lpnt-mariaparhammc' THEN 'mariaparham'
      WHEN base_index_name = 'lpnt-flemingcounty' THEN 'flemingcounty'
      WHEN base_index_name = 'lpnt-losalamosmc' THEN 'losalamos'
      WHEN base_index_name = 'lpnt-livingstonregionalhighpointhealth' THEN 'livingstonregional'
      WHEN base_index_name = 'lpnt-andalusiaregionalhospital' THEN 'andalusia'
      WHEN base_index_name = 'coloradoplainsmc' THEN 'coloradoplains'
      WHEN base_index_name = 'lpnt-stfrancishospital' THEN 'stfrancis'
      WHEN base_index_name = 'lpnt-carolinapines' THEN 'carolinapines'
      WHEN base_index_name = 'lpnt-trousdatemc' THEN 'trousdale'
      WHEN base_index_name = 'lpnt-palestineregionalmc' THEN 'palestineregional'
      WHEN base_index_name = 'lpnt-wythecountycommunity' THEN 'wythecounty'
      WHEN base_index_name = 'lpnt-nationalpark' THEN 'nationalpark'
      WHEN base_index_name = 'lpnt-saline' THEN 'salinememorialhospital'
      WHEN base_index_name = 'lpnt-centralcarolina' THEN 'centralcarolina'
      WHEN base_index_name = 'lpnt-sagewesthealthcare' THEN 'sagewest'
      WHEN base_index_name = 'lpnt-communitymc' THEN 'community'
      WHEN base_index_name = 'lpnt-memorialmclascruces' THEN 'lascruces'
      WHEN base_index_name = 'lpnt-lourdes' THEN 'lourdes'
      WHEN base_index_name = 'lpnt-trioshealth' THEN 'trios'
      WHEN base_index_name = 'lpnt-sumnerregionalmc' THEN 'sumnerregional'
      WHEN base_index_name = 'lpnt-wilsonmc' THEN 'wilsonmc'
      WHEN base_index_name = 'lpnt-personmemorialhospital' THEN 'personmemorial'
      WHEN base_index_name = 'lpnt-ennisregionalmc' THEN 'ennisregional'
      WHEN base_index_name = 'lpnt-fauquierhealth' THEN 'fauquier'
      WHEN base_index_name = 'lpnt-castleviewhospital' THEN 'castleview'
      WHEN base_index_name = 'lpnt-uphealthportagehealth' THEN 'portage'
      WHEN base_index_name = 'lpnt-uphealthbellmemorial' THEN 'bellmemorial'
      WHEN base_index_name = 'lpnt-sovahhealthmartinsville' THEN 'sovahhealth'
      WHEN base_index_name = 'lpnt-meadowviewregionalmc' THEN 'meadowview'
      WHEN base_index_name = 'lpnt-uphealthmarquettehealth' THEN 'marquettememorial'
      WHEN base_index_name = 'lpnt-riverviewregionalmc' THEN 'riverview'
      WHEN base_index_name = 'lpnt-strhswinchester' THEN 'lawrenceburg'
      WHEN base_index_name = 'lpnt-ashleyregionalmc' THEN 'ashley'
      WHEN base_index_name = 'lpnt-fryeregional' THEN 'fryeregional'
      WHEN base_index_name = 'lpnt-bourboncommunityhospital' THEN 'bourbon'
      WHEN base_index_name = 'lpnt-clinchvalleymc' THEN 'clinchvalley'
      WHEN base_index_name = 'lpnt-lakecumberlandrh' THEN 'lakecumberland'
      WHEN base_index_name = 'lpnt-loganregionalmc' THEN 'loganregional'
      WHEN base_index_name = 'loganmemorialhospital' THEN 'loganmemorial'
      WHEN base_index_name = 'lpnt-clarkregionalmc' THEN 'clarkregional'
      WHEN base_index_name = 'lpnt-bolivarmc' THEN 'bolivarmc'
      WHEN base_index_name = 'lpnt-twincountyregionalhealthcare' THEN 'twincounty'
      WHEN base_index_name = 'lpnt-harrisregional' THEN 'harrisregional'
      WHEN base_index_name = 'lpnt-valleyviewmc' THEN 'valleyview'
      WHEN base_index_name = 'lpnt-georgetowncommunity' THEN 'georgetown'
      WHEN base_index_name = 'lpnt-swaincommunityhospital' THEN 'swaincommunity'
      WHEN base_index_name = 'lpnt-lakehvasuregionalmc' THEN 'lakehavasuregional'
      WHEN base_index_name = 'scottmemorialhospital' THEN 'scottmemorial'
      WHEN base_index_name = 'lpnt-strhspulaski' THEN 'pulaski'
      WHEN base_index_name = 'lpnt-sovahhealthdanvillemc' THEN 'sovahhealthdanville'
      WHEN base_index_name = 'lpnt-vaughanregionalmc' THEN 'vaughnregional'
      WHEN base_index_name = 'lpnt-jacksonpurchasemc' THEN 'jacksonpurchase'
      WHEN base_index_name = 'lpnt-bluegrasscommunityhospital' THEN 'bluegrass'
      WHEN base_index_name = 'lpnt-northeasternnevadaregioanlhospital' THEN 'northeastnevada'
      WHEN base_index_name = 'lpnt-parkviewregionalhospital' THEN 'parkview'
      WHEN base_index_name = 'lpnt-ottumwarcch' THEN 'ottumwaregionalmedicalhealthcenter'
      WHEN base_index_name = 'lpnt-stjoseph' THEN 'stjoseph'
      WHEN base_index_name = 'lpnt-southwesternmc' THEN 'southwestern'
      WHEN base_index_name = 'lpnt-rutherfordregionalhealthsystem' THEN 'rutherford'
      WHEN base_index_name = 'lpnt-canyonvistarcch' THEN 'canyonvistamedicalcenter'
      WHEN base_index_name = 'lpnt-watertownregional' THEN 'watertown'
      WHEN base_index_name = 'lpnt-raleighgeneralhospital' THEN 'raleigh'
      WHEN base_index_name = 'lpnt-haywoodregional' THEN 'haywood'
      WHEN base_index_name = 'lpnt-williamettevalley' THEN 'williamette'
      WHEN base_index_name = 'lpnt-stmary' THEN 'saintmary'
      WHEN base_index_name = 'lpnt-clintonmemorial' AND COALESCE(pv1_1_3_1_1_1, '') != 'SPC' THEN 'clintonmemorial'
      ELSE NULL
    END AS facility_code,
    obr_1_20_1_1_1, obr_1_24_1_1_1, obr_1_27_1_1_1, obr_1_27_4_1_1,
    obr_1_2_1_1_1, obr_1_3_1_1_1, obr_1_4_1_1_1, obr_1_4_2_1_1,
    obr_1_4_3_1_1, obr_1_6_1_1_1, obr_1_7_1_1_1,
    orc_1_2_1_1_1, orc_1_3_1_1_1, orc_1_4_1_1_1, orc_1_4_2_1_1, orc_1_9_1_1_1,
    pid_1_2_1_1_1, pid_1_3_1_1_1, pid_1_3_1_2_1
  FROM base_cte
)
SELECT
  message_id,
  timestamp,
  facility_code,
  CASE
    WHEN facility_code IN ('westernplains','springview','flemingcounty','losalamos','livingstonregional','andalusia','coloradoplains','stfrancis','palestineregional','wythecounty','nationalpark','salinememorialhospital','centralcarolina','sagewest','community','lascruces','clintonmemorial','trios','wilsonmc','ennisregional','castleview','portage','sovahhealth','meadowview','marquettememorial','lawrenceburg','ashley','fryeregional','clinchvalley','lakecumberland','loganregional','loganmemorial','bolivarmc','twincounty','harrisregional','valleyview','georgetown','swaincommunity','lakehavasuregional','etowah','athens','vaughnregional','jacksonpurchase','bluegrass','northeastnevada','parkview','stjoseph','canyonvistamedicalcenter','raleigh','haywood','sportscenter') THEN obr_1_4_1_1_1
    WHEN facility_code IN ('parisregional','fauquier') THEN orc_1_4_1_1_1
    WHEN facility_code IN ('carolinapines','trousdale','lourdes','sumnerregional','personmemorial','bellmemorial','riverview','northalabamamedicalcenter','scottmemorial','shoalashospital','ottumwaregionalmedicalhealthcenter','southwestern','rutherford','williamette','saintmary') THEN obr_1_4_2_1_1
    ELSE NULL
  END AS procedure_code,
  CASE
    WHEN facility_code IN ('westernplains','springview','flemingcounty','losalamos','livingstonregional','andalusia','coloradoplains','stfrancis','palestineregional','wythecounty','nationalpark','salinememorialhospital','centralcarolina','sagewest','community','lascruces','clintonmemorial','trios','wilsonmc','ennisregional','castleview','portage','sovahhealth','meadowview','marquettememorial','lawrenceburg','ashley','fryeregional','clinchvalley','lakecumberland','loganregional','loganmemorial','bolivarmc','twincounty','harrisregional','valleyview','georgetown','swaincommunity','lakehavasuregional','etowah','athens','vaughnregional','jacksonpurchase','bluegrass','northeastnevada','parkview','stjoseph','canyonvistamedicalcenter','raleigh','haywood','sportscenter') THEN obr_1_4_2_1_1
    WHEN facility_code IN ('parisregional','fauquier') THEN orc_1_4_2_1_1
    WHEN facility_code IN ('carolinapines','trousdale','lourdes','sumnerregional','personmemorial','bellmemorial','riverview','scottmemorial','ottumwaregionalmedicalhealthcenter','southwestern','rutherford','williamette','saintmary') THEN obr_1_4_3_1_1
    WHEN facility_code IN ('northalabamamedicalcenter','shoalashospital') THEN NULL
    ELSE NULL
  END AS procedure_name,
  CASE
    WHEN facility_code IN ('westernplains','springview','flemingcounty','losalamos','livingstonregional','andalusia','coloradoplains','palestineregional','wythecounty','nationalpark','sagewest','lascruces','clintonmemorial','ennisregional','castleview','portage','sovahhealth','meadowview','lawrenceburg','ashley','clinchvalley','lakecumberland','loganregional','loganmemorial','bolivarmc','valleyview','georgetown','lakehavasuregional','etowah','athens','vaughnregional','jacksonpurchase','bluegrass','northeastnevada','parkview','raleigh','sportscenter') THEN obr_1_4_3_1_1
    WHEN facility_code IN ('parisregional','carolinapines','trousdale','lourdes','sumnerregional','personmemorial','fauquier','bellmemorial','riverview','northalabamamedicalcenter','scottmemorial','shoalashospital','ottumwaregionalmedicalhealthcenter','southwestern','rutherford','williamette','saintmary') THEN obr_1_4_1_1_1
    WHEN facility_code IN ('stfrancis','centralcarolina','community','trios','wilsonmc','marquettememorial','fryeregional','twincounty','harrisregional','swaincommunity','stjoseph','canyonvistamedicalcenter','haywood') THEN obr_1_24_1_1_1
    WHEN facility_code = 'salinememorialhospital' THEN NULL
    ELSE NULL
  END AS department_code,
  CASE
    WHEN facility_code IN ('westernplains','springview','flemingcounty','losalamos','livingstonregional','andalusia','coloradoplains','stfrancis','carolinapines','trousdale','palestineregional','wythecounty','nationalpark','salinememorialhospital','centralcarolina','sagewest','community','lascruces','clintonmemorial','lourdes','trios','wilsonmc','personmemorial','ennisregional','castleview','portage','bellmemorial','sovahhealth','meadowview','marquettememorial','riverview','lawrenceburg','ashley','northalabamamedicalcenter','fryeregional','clinchvalley','lakecumberland','loganregional','loganmemorial','bolivarmc','harrisregional','valleyview','georgetown','swaincommunity','lakehavasuregional','etowah','athens','scottmemorial','shoalashospital','vaughnregional','jacksonpurchase','bluegrass','northeastnevada','parkview','ottumwaregionalmedicalhealthcenter','southwestern','rutherford','canyonvistamedicalcenter','raleigh','sportscenter','williamette','saintmary') THEN pid_1_3_1_1_1
    WHEN facility_code IN ('parisregional','sumnerregional','fauquier','haywood') THEN NULL
    WHEN facility_code = 'twincounty' THEN pid_1_2_1_1_1
    WHEN facility_code = 'stjoseph' THEN pid_1_3_1_2_1
    ELSE NULL
  END AS mrn,
  NULL AS ordering_provider_npi,
  NULL AS ordering_provider_first_name,
  NULL AS ordering_provider_last_name,
  NULL AS visit_patient_class,
  CASE
    WHEN facility_code IN ('westernplains','springview','carolinapines','wythecounty','nationalpark','community','lascruces','clintonmemorial','lourdes','trios','sumnerregional','personmemorial','fauquier','bellmemorial','sovahhealth','meadowview','northalabamamedicalcenter','clinchvalley','lakecumberland','loganregional','twincounty','harrisregional','swaincommunity','scottmemorial','shoalashospital','vaughnregional','jacksonpurchase','stjoseph','southwestern','canyonvistamedicalcenter','raleigh','haywood','sportscenter','williamette','saintmary') THEN obr_1_2_1_1_1
    WHEN facility_code = 'parisregional' THEN orc_1_3_1_1_1
    WHEN facility_code IN ('flemingcounty','losalamos','livingstonregional','andalusia','coloradoplains','palestineregional','sagewest','ennisregional','castleview','lawrenceburg','ashley','loganmemorial','bolivarmc','valleyview','georgetown','lakehavasuregional','etowah','athens','bluegrass','northeastnevada','parkview') THEN obr_1_20_1_1_1
    WHEN facility_code IN ('stfrancis','trousdale','salinememorialhospital','centralcarolina','portage','marquettememorial','riverview','fryeregional','ottumwaregionalmedicalhealthcenter','rutherford') THEN obr_1_3_1_1_1
    WHEN facility_code = 'wilsonmc' THEN orc_1_2_1_1_1
    ELSE NULL
  END AS exam_id,
  CASE
    WHEN facility_code IN ('westernplains','springview','losalamos','stfrancis','trousdale','palestineregional','wythecounty','nationalpark','salinememorialhospital','centralcarolina','community','lascruces','clintonmemorial','lourdes','personmemorial','ennisregional','fauquier','portage','bellmemorial','sovahhealth','meadowview','riverview','northalabamamedicalcenter','fryeregional','loganregional','loganmemorial','valleyview','georgetown','shoalashospital','vaughnregional','jacksonpurchase','ottumwaregionalmedicalhealthcenter','canyonvistamedicalcenter','raleigh','sportscenter') THEN obr_1_7_1_1_1
    WHEN facility_code IN ('parisregional','sumnerregional','wilsonmc','clinchvalley','lakecumberland') THEN obr_1_6_1_1_1
    WHEN facility_code = 'flemingcounty' THEN orc_1_9_1_1_1
    WHEN facility_code IN ('livingstonregional','andalusia','coloradoplains','sagewest','castleview','lawrenceburg','ashley','bolivarmc','lakehavasuregional','etowah','athens','bluegrass','northeastnevada','parkview') THEN obr_1_27_1_1_1
    WHEN facility_code IN ('carolinapines','trios','marquettememorial','twincounty','harrisregional','swaincommunity','scottmemorial','stjoseph','southwestern','rutherford','haywood','williamette','saintmary') THEN obr_1_27_4_1_1
    ELSE NULL
  END AS date_performed
FROM facility_cte;
