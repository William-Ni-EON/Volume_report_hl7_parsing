--drop view vw_aaa;
--EXPLAIN ANALYZE select * from vw_aaa where timestamp >= '1/1/2026';
--CREATE INDEX idx_uchealth_parsed_ts_msgid
--ON uchealth_parsed (message_id,timestamp);
create view vw_aaa
as
select 
	m2.exam_id
	,m2.timestamp 
	,m2.mrn
	,m.sex as gender
	,m.dateofbirth
	,m2.procedure_code
	,m2.procedure_name
	,m2.department_code
	,m2.date_performed
	,m2.facility_code
	,f.name facility_name
	,fg.group_name
	,'aaa' as model
	,aaa.model_build_date
	,aaa.model_version
	,aaa.aaa_measure_type
	,aaa.aaa_size
	,aaa.aaa_units
	,aaa.aaa_classification
	,aaa.max_measure_sentence
	,aaa.past_max_measure
	,aaa.past_max_measure_sentence
	,m.report	
from messages m 
inner join ehrhub.lifepoint_parsed m2
on m.messageid = m2.message_id
inner join abdominal_aortic_aneurysm aaa 
on m.messageid = aaa.messageid
left join ehrhub.dm_facilities f 
on m2.facility_code = f.code
and f.site_id = 'lifepoint'
left join ehrhub.dm_facility_groups fg
on f.id = fg.facility_id;

--drop view vw_adrenal;
create view vw_adrenal
as
select 
	m2.exam_id
	,m2.timestamp
	,m2.mrn
	,m.sex as gender
	,m.dateofbirth
	,m2.procedure_code
	,m2.procedure_name
	,m2.department_code
	,m2.date_performed
	,m2.facility_code
	,f.name facility_name
	,fg.group_name
	,'adrenal' as model
	,adrenal.max_measure
	,adrenal.has_measure
	,adrenal.max_measure_text
	,adrenal.max_measure_location
	,adrenal.max_measure_sentence
	,adrenal.selected_measures_text
	,adrenal.selected_measures_sentences
	,adrenal.max_measure_modifier
	,adrenal.single_multiple_abnormality
	,adrenal.number_of_selected_measures
	,adrenal.laterality
	,adrenal.max_nodule_lobe
	,adrenal.max_nodule_shape
	,adrenal.max_nodule_shape_text
	,adrenal.max_nodule_density
	,adrenal.max_nodule_density_text
	,adrenal.max_nodule_margin
	,adrenal.max_nodule_margin_text
	,adrenal.max_nodule_calcification
	,adrenal.max_nodule_calcification_text
	,adrenal.abnormalities
	,adrenal.abnormality_text
	,adrenal.abnormality_sentences
	,adrenal.model_build_date
	,adrenal.model_version
	,adrenal.past_max_measure
	,adrenal.past_max_measure_sentence
	,m.report
from messages m 
inner join ehrhub.lifepoint_parsed m2
on m.messageid = m2.message_id
inner join adrenal adrenal 
on m.messageid = adrenal.messageid
left join ehrhub.dm_facilities f 
on m2.facility_code = f.code
and f.site_id = 'lifepoint'
left join ehrhub.dm_facility_groups fg
on f.id = fg.facility_id;

--drop view vw_breast
create view vw_breast
as
select 
	m2.exam_id
	,m2.timestamp
	,m2.mrn
	,m.sex as gender
	,m.dateofbirth
	,m2.procedure_code
	,m2.procedure_name
	,m2.department_code
	,m2.date_performed
	,m2.facility_code
	,f.name facility_name
	,fg.group_name
	,'breast' as model
	,breast.model_build_date
	,breast.model_version
	,breast.has_measure
	,breast.max_measure
	,breast.max_measure_text
	,breast.max_measure_location
	,breast.max_measure_sentence
	,breast.selected_measures_text
	,breast.selected_measures_sentences
	,breast.single_multiple_abnormality
	,breast.number_of_selected_measures
	,breast.laterality
	,breast.max_nodule_lobe
	,breast.max_nodule_shape
	,breast.max_nodule_shape_text
	,breast.max_nodule_density
	,breast.max_nodule_density_text
	,breast.max_nodule_margin
	,breast.max_nodule_margin_text
	,breast.max_nodule_calcification
	,breast.max_nodule_calcification_text
	,breast.max_measure_modifier
	,breast.max_measure_abnormality
	,breast.max_measure_organ
	,breast.extracted_birads
	,breast.has_birads
	,breast.max_birads
	,breast.max_birads_sentence
	,breast.past_max_measure
	,breast.past_max_measure_sentence
	,breast.breast_density
	,breast.breast_density_code
	,breast.breast_density_sentence
	,breast.breast_composition_code_epm
	,breast.breast_composition_text_epm	
	,m.report
from messages m 
inner join ehrhub.lifepoint_parsed m2
on m.messageid = m2.message_id
inner join breast breast 
on m.messageid = breast.messageid
left join ehrhub.dm_facilities f 
on m2.facility_code = f.code
and f.site_id = 'lifepoint'
left join ehrhub.dm_facility_groups fg
on f.id = fg.facility_id;

--drop view vw_cac;
create view vw_cac
as
select 
	m2.exam_id
	,m2.timestamp
	,m2.mrn
	,m.sex as gender
	,m.dateofbirth
	,m2.procedure_code
	,m2.procedure_name
	,m2.department_code
	,m2.date_performed
	,m2.facility_code
	,f.name facility_name
	,fg.group_name
	,'cac' as model
	,cac.has_measure
	,cac.max_measure
	,cac.extracted_measures
	,cac.calcium_score
	,cac.cac_unit
	,cac.cac_score_type
	,cac.cac_vessel
	,cac.cac_span_text
	,cac.cac_span_type
	,cac.calcium_score_sentence
	,cac.has_calcium_score
	,cac.has_calcium_score_verbal
	,cac.calcium_score_verbal
	,cac.calcium_score_verbal_span
	,cac.calcium_score_category
	,cac.calcium_score_category_sentence
	,cac.calcium_score_verbal_sentence
	,cac.has_calcium_score_category
	,cac.calcium_score_category_span
	,cac.calcium_score_category_source
	,cac.model_build_date
	,cac.model_version
	,m.report
from messages m 
inner join ehrhub.lifepoint_parsed m2
on m.messageid = m2.message_id
inner join cac cac 
on m.messageid = cac.messageid
left join ehrhub.dm_facilities f 
on m2.facility_code = f.code
and f.site_id = 'lifepoint'
left join ehrhub.dm_facility_groups fg
on f.id = fg.facility_id;

--drop view vw_lcs;
create view vw_lcs
as
select 
	m2.exam_id
	,m2.timestamp
	,m2.mrn
	,m.sex as gender
	,m.dateofbirth
	,m2.procedure_code
	,m2.procedure_name
	,m2.department_code
	,m2.date_performed
	,m2.facility_code
	,f.name facility_name
	,fg.group_name
	,'lcs' as model
	,lcs.model_version
	,lcs.signs_lung_cancer
	,lcs.patient_pack_years
	,lcs.smoking_status
	,lcs.years_since_quitting
	,lcs.ct_system_manufacturer
	,lcs.ct_system_model
	,lcs.tube_current_time_masec
	,lcs.peak_voltage_kv
	,lcs.scan_time_sec
	,lcs.scan_volume_zlength_cm
	,lcs.pitch
	,lcs.slice_thickness_mm
	,lcs.ct_dlp_mgy_cm
	,lcs.ct_dose_index_mgy
	,lcs.ct_dose_reduct_method
	,lcs.lung_rads_category
	,lcs.exam_result_s_modifier
	,lcs.exam_result_c_modifier
	,lcs.exam_result_s_modifier_category
	,lcs.has_measure
	,lcs.max_measure
	,lcs.max_measure_modifier
	,lcs.laterality
	,lcs.max_measure_location
	,lcs.max_measure_sentence
	,lcs.max_nodule_lobe
	,lcs.max_nodule_calcification
	,lcs.max_nodule_density
	,lcs.max_nodule_margin
	,lcs.max_nodule_shape
	,lcs.single_multiple_abnormality
	,lcs.model_build_date
	,lcs.past_max_measure
	,lcs.past_max_measure_sentence
	,lcs.max_rads_sentence
	,lcs.max_measure_text
	,lcs.max_nodule_calcification_text
	,lcs.max_nodule_density_text
	,lcs.max_nodule_margin_text
	,lcs.max_nodule_shape_text
	,lcs.number_of_selected_measures
	,lcs.selected_measures_sentences
	,lcs.selected_measures_text
	,lcs.max_measure_abnormality
	,lcs.max_measure_organ
	,lcs.max_measure_sentence_list
	,lcs.has_rads
	,lcs.extracted_rads
	,lcs.max_rads_span
	,lcs.has_s_modifier
	,lcs.s_modifier_sentence
	,lcs.extracted_s_modifiers
	,lcs.has_ppy
	,lcs.ppy_sentence
	,lcs.extracted_ppy
	,lcs.has_smoking_status
	,lcs.extracted_smoking_status
	,lcs.smoking_status_sentence
	,lcs.max_measure_calcification
	,lcs.max_measure_calcification_text
	,lcs.max_measure_density
	,lcs.max_measure_density_text
	,lcs.max_measure_margin
	,lcs.max_measure_margin_text
	,lcs.max_measure_lobe
	,lcs.max_measure_shape
	,lcs.max_measure_shape_text
	,lcs.max_measure_subcm
	,lcs.max_measure_location_axes
	,lcs.max_measure_location_axes_organ
	,lcs.max_measure_characteristics
	,lcs.is_single
	,lcs.max_measure_entities
	,lcs.max_measure_laterality
	,lcs.max_measure_location_id
	,lcs.selected_measure_texts
	,lcs.selected_measure_sentences
	,lcs.selected_measure_count
	,lcs.has_mass
	,lcs.max_mass
	,lcs.max_mass_modifier
	,lcs.max_mass_subcm
	,lcs.max_mass_text
	,lcs.max_mass_abnormality
	,lcs.max_mass_organ
	,lcs.max_mass_location
	,lcs.max_mass_location_axes
	,lcs.max_mass_location_axes_organ
	,lcs.max_mass_characteristics
	,lcs.max_mass_sentence
	,lcs.max_mass_sentence_list
	,lcs.is_single_mass
	,lcs.max_mass_entities
	,lcs.max_mass_laterality
	,lcs.max_mass_lobe
	,lcs.max_mass_location_id
	,lcs.mass_laterality
	,lcs.max_mass_shape
	,lcs.max_mass_shape_text
	,lcs.max_mass_density
	,lcs.max_mass_density_text
	,lcs.max_mass_margin
	,lcs.max_mass_margin_text
	,lcs.max_mass_calcification
	,lcs.max_mass_calcification_text
	,lcs.selected_mass_texts
	,lcs.selected_mass_sentences
	,lcs.selected_mass_count
	,lcs.past_max_mass
	,lcs.past_max_mass_sentence
	,lcs.has_pulmonary_nodule
	,lcs.max_pulmonary_nodule
	,lcs.max_pulmonary_nodule_modifier
	,lcs.max_pulmonary_nodule_subcm
	,lcs.max_pulmonary_nodule_text
	,lcs.max_pulmonary_nodule_abnormality
	,lcs.max_pulmonary_nodule_organ
	,lcs.max_pulmonary_nodule_location
	,lcs.max_pulmonary_nodule_location_axes
	,lcs.max_pulmonary_nodule_location_axes_organ
	,lcs.max_pulmonary_nodule_characteristics
	,lcs.max_pulmonary_nodule_sentence
	,lcs.max_pulmonary_nodule_sentence_list
	,lcs.is_single_pulmonary_nodule
	,lcs.max_pulmonary_nodule_entities
	,lcs.max_pulmonary_nodule_laterality
	,lcs.max_pulmonary_nodule_lobe
	,lcs.max_pulmonary_nodule_location_id
	,lcs.pulmonary_nodule_laterality
	,lcs.max_pulmonary_nodule_shape
	,lcs.max_pulmonary_nodule_shape_text
	,lcs.max_pulmonary_nodule_density
	,lcs.max_pulmonary_nodule_density_text
	,lcs.max_pulmonary_nodule_margin
	,lcs.max_pulmonary_nodule_margin_text
	,lcs.max_pulmonary_nodule_calcification
	,lcs.max_pulmonary_nodule_calcification_text
	,lcs.selected_pulmonary_nodule_texts
	,lcs.selected_pulmonary_nodule_sentences
	,lcs.selected_pulmonary_nodule_count
	,lcs.past_max_pulmonary_nodule
	,lcs.past_max_pulmonary_nodule_sentence
	,lcs.has_fissural_nodule
	,lcs.max_fissural_nodule
	,lcs.max_fissural_nodule_modifier
	,lcs.max_fissural_nodule_subcm
	,lcs.max_fissural_nodule_text
	,lcs.max_fissural_nodule_abnormality
	,lcs.max_fissural_nodule_organ
	,lcs.max_fissural_nodule_location
	,lcs.max_fissural_nodule_location_axes
	,lcs.max_fissural_nodule_location_axes_org
	,lcs.max_fissural_nodule_characteristics
	,lcs.max_fissural_nodule_sentence
	,lcs.max_fissural_nodule_sentence_list
	,lcs.is_single_fissural_nodule
	,lcs.max_fissural_nodule_entities
	,lcs.max_fissural_nodule_laterality
	,lcs.max_fissural_nodule_lobe
	,lcs.max_fissural_nodule_location_id
	,lcs.fissural_nodule_laterality
	,lcs.max_fissural_nodule_shape
	,lcs.max_fissural_nodule_shape_text
	,lcs.max_fissural_nodule_density
	,lcs.max_fissural_nodule_density_text
	,lcs.max_fissural_nodule_margin
	,lcs.max_fissural_nodule_margin_text
	,lcs.max_fissural_nodule_calcification
	,lcs.max_fissural_nodule_calcification_text
	,lcs.selected_fissural_nodule_texts
	,lcs.selected_fissural_nodule_sentences
	,lcs.selected_fissural_nodule_count
	,lcs.past_max_fissural_nodule
	,lcs.past_max_fissural_nodule_sentence
	,m.report
from messages m 
inner join ehrhub.lifepoint_parsed m2
on m.messageid = m2.message_id
inner join lung_screen_extractor lcs 
on m.messageid = lcs.messageid
left join ehrhub.dm_facilities f 
on m2.facility_code = f.code
and f.site_id = 'lifepoint'
left join ehrhub.dm_facility_groups fg
on f.id = fg.facility_id;

--drop view vw_liver;
create view vw_liver
as
select 
	m2.exam_id
	,m2.timestamp
	,m2.mrn
	,m.sex as gender
	,m.dateofbirth
	,m2.procedure_code
	,m2.procedure_name
	,m2.department_code
	,m2.date_performed
	,m2.facility_code
	,f.name facility_name
	,fg.group_name
	,'liver' as model
	,liver.model_version
	,liver.max_measure
	,liver.has_measure
	,liver.max_measure_text
	,liver.max_measure_location
	,liver.max_measure_sentence
	,liver.selected_measures_text
	,liver.selected_measures_sentences
	,liver.single_multiple_abnormality
	,liver.number_of_selected_measures
	,liver.laterality
	,liver.max_nodule_lobe
	,liver.max_nodule_shape
	,liver.max_nodule_shape_text
	,liver.max_nodule_density
	,liver.max_nodule_density_text
	,liver.max_nodule_margin
	,liver.max_nodule_margin_text
	,liver.max_nodule_calcification
	,liver.max_nodule_calcification_text
	,liver.model_build_date
	,liver.past_max_measure
	,liver.past_max_measure_sentence
	,liver.max_measure_modifier
	,liver.max_measure_abnormality
	,liver.max_measure_organ	
	,m.report
from messages m 
inner join ehrhub.lifepoint_parsed m2
on m.messageid = m2.message_id
inner join liver liver 
on m.messageid = liver.messageid
left join ehrhub.dm_facilities f 
on m2.facility_code = f.code
and f.site_id = 'lifepoint'
left join ehrhub.dm_facility_groups fg
on f.id = fg.facility_id;

--drop view vw_lung;
create view vw_lung
as
select 
	m2.exam_id
	,m2.timestamp
	,m2.mrn
	,m.sex as gender
	,m.dateofbirth
	,m2.procedure_code
	,m2.procedure_name
	,m2.department_code
	,m2.date_performed
	,m2.facility_code
	,f.name facility_name
	,fg.group_name
	,'lung' as model
	,lung.model_version
	,lung.has_measure
	,lung.laterality
	,lung.max_measure
	,lung.max_measure_location
	,lung.max_measure_sentence
	,lung.max_measure_text
	,lung.max_nodule_calcification
	,lung.max_nodule_calcification_text
	,lung.max_nodule_density
	,lung.max_nodule_density_text
	,lung.max_nodule_margin
	,lung.max_nodule_margin_text
	,lung.max_nodule_lobe
	,lung.max_nodule_shape
	,lung.max_nodule_shape_text
	,lung.number_of_selected_measures
	,lung.selected_measures_sentences
	,lung.single_multiple_abnormality
	,lung.selected_measures_text
	,lung.max_measure_modifier
	,lung.model_build_date
	,lung.past_max_measure
	,lung.past_max_measure_sentence
	,lung.max_measure_abnormality
	,lung.max_measure_organ
	,lung.max_measure_sentence_list
	,lung.max_measure_calcification
	,lung.max_measure_calcification_text
	,lung.max_measure_density
	,lung.max_measure_density_text
	,lung.max_measure_margin
	,lung.max_measure_margin_text
	,lung.max_measure_lobe
	,lung.max_measure_shape
	,lung.max_measure_shape_text
	,lung.max_measure_subcm
	,lung.max_measure_location_axes
	,lung.max_measure_location_axes_organ
	,lung.max_measure_characteristics
	,lung.is_single
	,lung.max_measure_entities
	,lung.max_measure_laterality
	,lung.max_measure_location_id
	,lung.selected_measure_texts
	,lung.selected_measure_sentences
	,lung.selected_measure_count
	,lung.has_mass
	,lung.max_mass
	,lung.max_mass_modifier
	,lung.max_mass_subcm
	,lung.max_mass_text
	,lung.max_mass_abnormality
	,lung.max_mass_organ
	,lung.max_mass_location
	,lung.max_mass_location_axes
	,lung.max_mass_location_axes_organ
	,lung.max_mass_characteristics
	,lung.max_mass_sentence
	,lung.max_mass_sentence_list
	,lung.is_single_mass
	,lung.max_mass_entities
	,lung.max_mass_laterality
	,lung.max_mass_lobe
	,lung.max_mass_location_id
	,lung.mass_laterality
	,lung.max_mass_shape
	,lung.max_mass_shape_text
	,lung.max_mass_density
	,lung.max_mass_density_text
	,lung.max_mass_margin
	,lung.max_mass_margin_text
	,lung.max_mass_calcification
	,lung.max_mass_calcification_text
	,lung.selected_mass_texts
	,lung.selected_mass_sentences
	,lung.selected_mass_count
	,lung.has_pulmonary_nodule
	,lung.max_pulmonary_nodule
	,lung.max_pulmonary_nodule_modifier
	,lung.max_pulmonary_nodule_subcm
	,lung.max_pulmonary_nodule_text
	,lung.max_pulmonary_nodule_abnormality
	,lung.max_pulmonary_nodule_organ
	,lung.max_pulmonary_nodule_location
	,lung.max_pulmonary_nodule_location_axes
	,lung.max_pulmonary_nodule_location_axes_organ
	,lung.max_pulmonary_nodule_characteristics
	,lung.max_pulmonary_nodule_sentence
	,lung.max_pulmonary_nodule_sentence_list
	,lung.is_single_pulmonary_nodule
	,lung.max_pulmonary_nodule_entities
	,lung.max_pulmonary_nodule_laterality
	,lung.max_pulmonary_nodule_lobe
	,lung.max_pulmonary_nodule_location_id
	,lung.pulmonary_nodule_laterality
	,lung.max_pulmonary_nodule_shape
	,lung.max_pulmonary_nodule_shape_text
	,lung.max_pulmonary_nodule_density
	,lung.max_pulmonary_nodule_density_text
	,lung.max_pulmonary_nodule_margin
	,lung.max_pulmonary_nodule_margin_text
	,lung.max_pulmonary_nodule_calcification
	,lung.max_pulmonary_nodule_calcification_text
	,lung.selected_pulmonary_nodule_texts
	,lung.selected_pulmonary_nodule_sentences
	,lung.selected_pulmonary_nodule_count
	,lung.has_fissural_nodule
	,lung.max_fissural_nodule
	,lung.max_fissural_nodule_modifier
	,lung.max_fissural_nodule_subcm
	,lung.max_fissural_nodule_text
	,lung.max_fissural_nodule_abnormality
	,lung.max_fissural_nodule_organ
	,lung.max_fissural_nodule_location
	,lung.max_fissural_nodule_location_axes
	,lung.max_fissural_nodule_location_axes_org
	,lung.max_fissural_nodule_characteristics
	,lung.max_fissural_nodule_sentence
	,lung.max_fissural_nodule_sentence_list
	,lung.is_single_fissural_nodule
	,lung.max_fissural_nodule_entities
	,lung.max_fissural_nodule_laterality
	,lung.max_fissural_nodule_lobe
	,lung.max_fissural_nodule_location_id
	,lung.fissural_nodule_laterality
	,lung.max_fissural_nodule_shape
	,lung.max_fissural_nodule_shape_text
	,lung.max_fissural_nodule_density
	,lung.max_fissural_nodule_density_text
	,lung.max_fissural_nodule_margin
	,lung.max_fissural_nodule_margin_text
	,lung.max_fissural_nodule_calcification
	,lung.max_fissural_nodule_calcification_text
	,lung.selected_fissural_nodule_texts
	,lung.selected_fissural_nodule_sentences
	,lung.selected_fissural_nodule_count	
	,m.report
from messages m 
inner join ehrhub.lifepoint_parsed m2
on m.messageid = m2.message_id
inner join spacy_incidentals lung 
on m.messageid = lung.messageid
left join ehrhub.dm_facilities f 
on m2.facility_code = f.code
and f.site_id = 'lifepoint'
left join ehrhub.dm_facility_groups fg
on f.id = fg.facility_id;

--drop view vw_pancreas;
create view vw_pancreas
as
select 
	m2.exam_id
	,m2.timestamp
	,m2.mrn
	,m.sex as gender
	,m.dateofbirth
	,m2.procedure_code
	,m2.procedure_name
	,m2.department_code
	,m2.date_performed
	,m2.facility_code
	,f.name facility_name
	,fg.group_name
	,'pancreas' as model
	,pancreas.model_version
	,pancreas.has_measure
	,pancreas.max_measure
	,pancreas.max_measure_sentence
	,pancreas.model_build_date
	,pancreas.last_updated_at
	,pancreas.max_measure_location
	,pancreas.max_measure_modifier
	,pancreas.max_measure_abnormality
	,pancreas.max_measure_organ
	,pancreas.single_multiple_abnormality
	,pancreas.has_panc_duct_diameter
	,pancreas.max_panc_duct_diameter
	,pancreas.panc_duct_diameter_enlargement_mentioned
	,pancreas.max_panc_duct_diameter_sent
	,pancreas.has_bile_duct_diameter
	,pancreas.max_bile_duct_diameter
	,pancreas.bile_duct_diameter_enlargement_mentioned
	,pancreas.max_bile_duct_diameter_sent
	,pancreas.has_duct_diameter
	,pancreas.max_duct_diameter
	,pancreas.max_duct_diameter_enlargement_mentioned
	,pancreas.max_duct_diameter_sent
	,pancreas.panc_duct_enlargement_mention
	,pancreas.panc_duct_enlargement_sent
	,pancreas.panc_duct_enlargement_negated_mention
	,pancreas.panc_duct_enlargement_negated_sent
	,pancreas.bile_duct_enlargement_mention
	,pancreas.bile_duct_enlargement_sent
	,pancreas.bile_duct_enlargement_negated_mention
	,pancreas.bile_duct_enlargement_negated_sent
	,pancreas.past_max_measure
	,pancreas.past_max_measure_sentence
	,pancreas.laterality	
	,m.report
from messages m 
inner join ehrhub.lifepoint_parsed m2
on m.messageid = m2.message_id
inner join spacy_pancreatic_cyst pancreas 
on m.messageid = pancreas.messageid
left join ehrhub.dm_facilities f 
on m2.facility_code = f.code
and f.site_id = 'lifepoint'
left join ehrhub.dm_facility_groups fg
on f.id = fg.facility_id;

--drop view vw_renal;
create view vw_renal
as
select 
	m2.exam_id
	,m2.timestamp
	,m2.mrn
	,m.sex as gender
	,m.dateofbirth
	,m2.procedure_code
	,m2.procedure_name
	,m2.department_code
	,m2.date_performed
	,m2.facility_code
	,f.name facility_name
	,fg.group_name
	,'renal' as model
	,renal.max_measure
	,renal.has_measure
	,renal.max_measure_text
	,renal.max_measure_location
	,renal.max_measure_sentence
	,renal.selected_measures_text
	,renal.selected_measures_sentences
	,renal.max_measure_modifier
	,renal.single_multiple_abnormality
	,renal.number_of_selected_measures
	,renal.laterality
	,renal.max_nodule_lobe
	,renal.max_nodule_shape
	,renal.max_nodule_shape_text
	,renal.max_nodule_density
	,renal.max_nodule_density_text
	,renal.max_nodule_margin
	,renal.max_nodule_margin_text
	,renal.max_nodule_calcification
	,renal.max_nodule_calcification_text
	,renal.model_build_date
	,renal.model_version
	,renal.last_updated_at
	,renal.has_bosniak
	,renal.max_bosniak
	,renal.max_bosniak_sentence
	,renal.past_max_measure
	,renal.past_max_measure_sentence
	,renal.max_measure_abnormality
	,renal.max_measure_organ
	,renal.extracted_bosniak
	,m.report
from messages m 
inner join ehrhub.lifepoint_parsed m2
on m.messageid = m2.message_id
inner join renal renal 
on m.messageid = renal.messageid
left join ehrhub.dm_facilities f 
on m2.facility_code = f.code
and f.site_id = 'lifepoint'
left join ehrhub.dm_facility_groups fg
on f.id = fg.facility_id;

--drop view vw_taa;
create view vw_taa
as
select 
	m2.exam_id
	,m2.timestamp
	,m2.mrn
	,m.sex as gender
	,m.dateofbirth
	,m2.procedure_code
	,m2.procedure_name
	,m2.department_code
	,m2.date_performed
	,m2.facility_code
	,f.name facility_name
	,fg.group_name
	,'taa' as model
	,taa.device_id
	,taa.device_sentence
	,taa.device_text
	,taa.has_device
	,taa.has_measure
	,taa.max_measure
	,taa.max_measure_abnormality
	,taa.max_measure_location
	,taa.max_measure_modifier
	,taa.max_measure_organ
	,taa.max_measure_sentence
	,taa.max_measure_text
	,taa.model_version
	,taa.selected_measures_sentences
	,taa.selected_measures_text
	,taa.model_build_date
	,taa.past_max_measure
	,taa.past_max_measure_sentence	
	,m.report
from messages m 
inner join ehrhub.lifepoint_parsed m2
on m.messageid = m2.message_id
inner join thoracic_aortic_aneurysm taa 
on m.messageid = taa.messageid
left join ehrhub.dm_facilities f 
on m2.facility_code = f.code
and f.site_id = 'lifepoint'
left join ehrhub.dm_facility_groups fg
on f.id = fg.facility_id;

--drop view vw_thyroid;
create view vw_thyroid
as
select 
	m2.exam_id
	,m2.timestamp
	,m2.mrn
	,m.sex as gender
	,m.dateofbirth
	,m2.procedure_code
	,m2.procedure_name
	,m2.department_code
	,m2.date_performed
	,m2.facility_code
	,f.name	facility_name
	,fg.group_name
	,'thyroid' as model
	,thyroid.model_version
	,thyroid.has_measure
	,thyroid.max_measure
	,thyroid.ti_rads
	,thyroid.messageid
	,thyroid.max_measure_sentence
	,thyroid.model_build_date
	,thyroid.last_updated_at
	,thyroid.past_max_measure
	,thyroid.past_max_measure_sentence
	,thyroid.max_measure_location
	,thyroid.max_measure_modifier
	,thyroid.max_measure_organ
	,thyroid.max_measure_abnormality
	,thyroid.single_multiple_abnormality
	,thyroid.laterality
	,thyroid.max_nodule_shape
	,thyroid.max_nodule_margin
	,thyroid.max_nodule_calcification
	,thyroid.max_nodule_density	
	,m.report
from messages m 
inner join ehrhub.lifepoint_parsed m2
on m.messageid = m2.message_id
inner join thyroid thyroid 
on m.messageid = thyroid.messageid
left join ehrhub.dm_facilities f 
on m2.facility_code = f.code
and f.site_id = 'lifepoint'
left join ehrhub.dm_facility_groups fg
on f.id = fg.facility_id;

GRANT SELECT ON vw_aaa TO eon_readwrite;
GRANT SELECT ON vw_adrenal TO eon_readwrite;
GRANT SELECT ON vw_breast TO eon_readwrite;
GRANT SELECT ON vw_cac TO eon_readwrite;
GRANT SELECT ON vw_lcs TO eon_readwrite;
GRANT SELECT ON vw_liver TO eon_readwrite;
GRANT SELECT ON vw_lung TO eon_readwrite;
GRANT SELECT ON vw_pancreas TO eon_readwrite;
GRANT SELECT ON vw_renal TO eon_readwrite;
GRANT SELECT ON vw_taa TO eon_readwrite;
GRANT SELECT ON vw_thyroid TO eon_readwrite;

CREATE INDEX ON ascension.spacy_incidentals (messageid) WHERE has_measure IS TRUE;
CREATE INDEX ON ascension.spacy_pancreatic_cyst (messageid) WHERE has_measure IS TRUE;
CREATE INDEX ON ascension.liver (messageid) WHERE has_measure IS TRUE;
CREATE INDEX ON ascension.thoracic_aortic_aneurysm (messageid) WHERE has_measure IS TRUE;


