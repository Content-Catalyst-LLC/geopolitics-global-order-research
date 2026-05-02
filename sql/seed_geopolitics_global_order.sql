PRAGMA foreign_keys = ON;

INSERT OR REPLACE INTO source_hierarchy (source_tier, source_type, description, preferred_use) VALUES
(1, 'official_institution', 'Official website or document from an international organization, state institution, alliance, or regional body.', 'Use for institutional identity, formal mandates, official policy, and primary records.'),
(1, 'official_data_source', 'Official or authoritative dataset from a recognized institution.', 'Use for empirical claims involving finance, trade, development, energy, demographics, security, or economic indicators.'),
(1, 'treaty_or_agreement', 'Treaty, charter, formal agreement, or institutional founding text.', 'Use for legal commitments and formal institutional architecture.'),
(2, 'institutional_report', 'Report issued by a recognized international organization, public agency, or official commission.', 'Use for policy positions, institutional analysis, and global governance evidence.'),
(3, 'scholarly_book', 'Academic monograph, university press book, or major scholarly text.', 'Use for historical context, theory, and interpretation.'),
(3, 'scholarly_article', 'Peer-reviewed academic article or specialist scholarship.', 'Use for scholarly argument, theory, and empirical research.'),
(4, 'research_institute', 'Research institute, think tank, or policy research source.', 'Use carefully for policy analysis, regional assessments, and data interpretation.'),
(5, 'journalism', 'High-quality reporting from reputable news organizations.', 'Use for chronology, current events, political context, and field reporting.');

INSERT OR REPLACE INTO regions (region_key, region_name, region_type, parent_region, description, priority) VALUES
('global', 'Global', 'global', NULL, 'The global international system and world-order level of analysis.', 1),
('europe', 'Europe', 'continent', 'global', 'European regional order, EU politics, NATO, security architecture, and historical state-system development.', 1),
('eurasia', 'Eurasia', 'transregional', 'global', 'Continental strategic space linking Europe, Russia, Central Asia, China, and major land corridors.', 1),
('indo_pacific', 'Indo-Pacific', 'maritime_region', 'global', 'Maritime and strategic region linking the Indian Ocean, Pacific Ocean, East Asia, South Asia, and Oceania.', 1),
('middle_east', 'Middle East', 'region', 'global', 'Strategic region shaped by energy systems, external intervention, conflict, religious politics, and trade corridors.', 1),
('africa', 'Africa', 'continent', 'global', 'Continental geopolitical space shaped by sovereignty, development, extraction, demographics, regional institutions, and postcolonial order.', 1),
('latin_america', 'Latin America', 'region', 'global', 'Region shaped by hemispheric power, dependency, commodities, development, debt, and autonomy politics.', 2),
('arctic', 'Arctic', 'strategic_region', 'global', 'Climate-sensitive strategic region involving shipping, resources, Indigenous communities, and military positioning.', 2),
('global_south', 'Global South', 'transregional', 'global', 'Political and analytical category for states and communities shaped by colonialism, development inequality, and institutional asymmetry.', 1),
('maritime_chokepoints', 'Maritime Chokepoints', 'strategic_corridor', 'global', 'Strategic maritime passages central to trade, energy security, naval power, and supply-chain risk.', 1),
('digital_infrastructure', 'Digital Infrastructure Space', 'infrastructure_zone', 'global', 'Undersea cables, satellites, cloud systems, data centers, standards, cyber systems, and platform infrastructure.', 2);

INSERT OR REPLACE INTO actors (actor_key, actor_name, actor_type, primary_region, description, priority) VALUES
('united_states', 'United States', 'state', 'global', 'Major military, financial, technological, and institutional power in the contemporary international system.', 1),
('china', 'China', 'state', 'indo_pacific', 'Major rising power central to industrial production, regional order, technology competition, and global development finance.', 1),
('russia', 'Russia', 'state', 'eurasia', 'Major military and energy power central to Eurasian security, nuclear deterrence, and post-Soviet geopolitics.', 1),
('european_union', 'European Union', 'regional_organization', 'europe', 'Regional organization and economic bloc with major regulatory, trade, development, and diplomatic influence.', 1),
('india', 'India', 'state', 'indo_pacific', 'Major South Asian and Indo-Pacific power with growing demographic, economic, military, and diplomatic influence.', 1),
('african_union', 'African Union', 'regional_organization', 'africa', 'Continental organization central to African diplomacy, security cooperation, development, and regional governance.', 1),
('asean', 'Association of Southeast Asian Nations', 'regional_organization', 'indo_pacific', 'Regional organization central to Southeast Asian diplomacy, regionalism, and strategic balancing.', 1),
('brics', 'BRICS', 'intergovernmental_forum', 'global_south', 'Intergovernmental grouping associated with multipolarity, development finance, and Global South coordination.', 2),
('g7', 'Group of Seven', 'intergovernmental_forum', 'global', 'Forum of advanced industrial economies with influence over finance, sanctions, development, and global governance.', 2),
('g20', 'Group of Twenty', 'intergovernmental_forum', 'global', 'Forum connecting advanced and emerging economies in global economic governance.', 1),
('nato', 'North Atlantic Treaty Organization', 'security_alliance', 'europe', 'Collective defense alliance central to transatlantic security and European military order.', 1),
('world_bank', 'World Bank', 'development_institution', 'global', 'Development finance institution central to development lending, poverty reduction, and economic policy.', 1),
('imf', 'International Monetary Fund', 'financial_institution', 'global', 'Global financial institution central to monetary stability, crisis lending, debt, and macroeconomic policy.', 1),
('wto', 'World Trade Organization', 'trade_institution', 'global', 'Institutional framework for global trade rules and trade dispute settlement.', 1);

INSERT OR REPLACE INTO institutions (institution_key, name, type, region_key, official_url, notes) VALUES
('un', 'United Nations', 'international_organization', 'global', 'https://www.un.org/en/', 'Central multilateral institution of the post-1945 order.'),
('nato', 'North Atlantic Treaty Organization', 'security_alliance', 'europe', 'https://www.nato.int/', 'Collective defense alliance central to transatlantic security.'),
('eu', 'European Union', 'regional_organization', 'europe', 'https://european-union.europa.eu/', 'Regional political and economic union with major regulatory influence.'),
('au', 'African Union', 'regional_organization', 'africa', 'https://au.int/', 'Continental organization for African cooperation and diplomacy.'),
('asean', 'Association of Southeast Asian Nations', 'regional_organization', 'indo_pacific', 'https://asean.org/', 'Regional organization for Southeast Asian cooperation.'),
('imf', 'International Monetary Fund', 'financial_institution', 'global', 'https://www.imf.org/en/Home', 'Global monetary and financial institution.'),
('world_bank', 'World Bank', 'development_institution', 'global', 'https://www.worldbank.org/', 'Development finance institution.'),
('wto', 'World Trade Organization', 'trade_institution', 'global', 'https://www.wto.org/', 'Global trade institution.'),
('oecd', 'Organisation for Economic Co-operation and Development', 'policy_forum', 'global', 'https://www.oecd.org/', 'Policy forum and data source for advanced and partner economies.'),
('unctad', 'United Nations Conference on Trade and Development', 'un_body', 'global', 'https://unctad.org/', 'UN body focused on trade, development, investment, and economic asymmetry.'),
('undp', 'United Nations Development Programme', 'un_body', 'global', 'https://www.undp.org/', 'UN development agency and source for human development analysis.'),
('sipri', 'Stockholm International Peace Research Institute', 'research_institute', 'global', 'https://www.sipri.org/', 'Authoritative research institute for arms, conflict, military spending, and peace research.'),
('iea', 'International Energy Agency', 'energy_institution', 'global', 'https://www.iea.org/', 'Energy data and policy institution.');

INSERT OR REPLACE INTO alliances (alliance_key, name, alliance_type, region_key, formation_year, official_url, notes) VALUES
('nato', 'North Atlantic Treaty Organization', 'collective_defense', 'europe', 1949, 'https://www.nato.int/', 'Collective defense alliance based on the North Atlantic Treaty.'),
('au', 'African Union', 'regional_organization', 'africa', 2002, 'https://au.int/', 'Continental organization with peace and security architecture.'),
('asean', 'Association of Southeast Asian Nations', 'regional_organization', 'indo_pacific', 1967, 'https://asean.org/', 'Regional organization central to Southeast Asian diplomacy.'),
('eu', 'European Union', 'regional_union', 'europe', 1993, 'https://european-union.europa.eu/', 'Regional union with major economic, regulatory, and diplomatic power.'),
('quad', 'Quadrilateral Security Dialogue', 'minilateral_forum', 'indo_pacific', 2007, 'https://www.dfat.gov.au/international-relations/regional-architecture/quad', 'Minilateral forum involving Australia, India, Japan, and the United States.'),
('aukus', 'AUKUS', 'security_partnership', 'indo_pacific', 2021, 'https://www.royalnavy.mod.uk/news-and-latest-activity/features/aukus', 'Security partnership involving Australia, the United Kingdom, and the United States.'),
('brics', 'BRICS', 'intergovernmental_forum', 'global_south', 2009, 'https://brics-russia2024.ru/en/', 'Forum associated with emerging powers and multipolarity.'),
('g7', 'Group of Seven', 'intergovernmental_forum', 'global', 1975, 'https://www.g7italy.it/en/', 'Forum of advanced industrial economies.'),
('g20', 'Group of Twenty', 'intergovernmental_forum', 'global', 1999, 'https://www.g20.org/', 'Forum for global economic coordination.');

INSERT OR REPLACE INTO conflicts (conflict_key, title, region_key, start_year, end_year, status, primary_actors, source_focus, notes) VALUES
('cold_war', 'Cold War', 'global', 1947, 1991, 'historical', 'United States; Soviet Union; allies; nonaligned states', 'Historical scholarship; archives; diplomatic history', 'Bipolar global order with ideological, military, nuclear, and proxy-conflict dimensions.'),
('post_cold_war_order', 'Post-Cold War Order', 'global', 1991, NULL, 'ongoing', 'United States; NATO; Russia; China; EU; Global South states', 'Official documents; scholarship; institutional records', 'Period shaped by US primacy, globalization, institutional expansion, and later fragmentation.'),
('russia_ukraine_war', 'Russia-Ukraine War', 'europe', 2014, NULL, 'ongoing', 'Russia; Ukraine; NATO; EU; United States', 'UN records; official statements; credible reporting; scholarship', 'Major European security crisis involving sovereignty, territorial integrity, war, sanctions, and alliance politics.'),
('south_china_sea_disputes', 'South China Sea Disputes', 'indo_pacific', 1947, NULL, 'ongoing', 'China; Philippines; Vietnam; Malaysia; Brunei; Taiwan; United States', 'UNCLOS materials; arbitral award; official statements', 'Maritime and territorial disputes involving navigation, resources, legal claims, and strategic competition.'),
('middle_east_conflict_system', 'Middle East Regional Conflict System', 'middle_east', 1948, NULL, 'ongoing', 'Regional states; external powers; non-state actors', 'UN records; scholarship; official statements; humanitarian reporting', 'Regional conflict complex shaped by borders, external intervention, security dilemmas, energy, occupation, and political legitimacy.'),
('sahel_security_crisis', 'Sahel Security Crisis', 'africa', 2012, NULL, 'ongoing', 'Sahel states; regional organizations; external actors; armed groups', 'UN reports; AU and ECOWAS materials; credible reporting', 'Conflict and governance crisis involving insurgency, intervention, state capacity, climate stress, and postcolonial security structures.'),
('debt_development_crises', 'Debt and Development Crises', 'global_south', 1980, NULL, 'ongoing', 'Debtor states; IMF; World Bank; creditors; regional blocs', 'IMF; World Bank; UNCTAD; scholarship', 'Long-running political economy issue involving debt, adjustment, sovereignty, and development constraint.'),
('climate_security_risk', 'Climate Security Risk', 'global', 2000, NULL, 'ongoing', 'Climate-vulnerable states; major emitters; UN bodies; development institutions', 'IPCC; UN; World Bank; scholarship', 'Cross-cutting risk involving climate stress, adaptation, migration, food systems, conflict, and loss and damage.');

INSERT OR REPLACE INTO strategic_concepts (concept_key, concept_name, concept_family, description, priority) VALUES
('balance_of_power', 'Balance of Power', 'international_relations', 'Distribution of power intended to prevent domination by a single actor or coalition.', 1),
('hegemony', 'Hegemony', 'global_order', 'Dominant power position involving material capability, institutional influence, and legitimacy claims.', 1),
('multipolarity', 'Multipolarity', 'global_order', 'International system with multiple major centers of power.', 1),
('great_power_competition', 'Great Power Competition', 'strategy', 'Strategic rivalry among major powers over security, institutions, technology, and global order.', 1),
('deterrence', 'Deterrence', 'security', 'Use of capability and credibility to prevent adversary action by threat of cost.', 1),
('strategic_autonomy', 'Strategic Autonomy', 'foreign_policy', 'Capacity of actors to make independent strategic choices despite alliance, economic, or institutional constraints.', 1),
('nonalignment', 'Nonalignment', 'global_south', 'Political strategy of avoiding full alignment with dominant power blocs while preserving autonomy.', 1),
('dependency', 'Dependency', 'political_economy', 'Condition in which development, finance, trade, or security options are constrained by external structures.', 1),
('world_systems_analysis', 'World-Systems Analysis', 'political_economy', 'Analysis of core, semi-periphery, and periphery relations within historical capitalism.', 2),
('weaponized_interdependence', 'Weaponized Interdependence', 'political_economy', 'Use of network centrality in finance, technology, trade, or infrastructure for coercive power.', 1),
('securitization', 'Securitization', 'security_theory', 'Process by which issues are framed as security threats requiring exceptional measures.', 2),
('critical_geopolitics', 'Critical Geopolitics', 'theory', 'Study of how maps, narratives, categories, and representations produce geopolitical meaning.', 1),
('global_governance', 'Global Governance', 'institutions', 'Institutional and normative coordination of transnational problems without world government.', 1),
('human_security', 'Human Security', 'security', 'People-centered security framework focused on survival, dignity, livelihood, health, and freedom from fear and want.', 2),
('climate_security', 'Climate Security', 'environment', 'Security implications of climate stress, vulnerability, adaptation, displacement, and ecological disruption.', 2);

INSERT OR REPLACE INTO planned_articles
(slug, title, status, domain_key, priority, article_type, source_focus, notes)
VALUES
('geopolitical-strategy-great-power-competition', 'Geopolitical Strategy and Great Power Competition', 'planned', 'foundations', 1, 'foundation', 'IR theory; official strategy documents; historical scholarship', 'Core strategic foundation article.'),
('geography-power-international-politics', 'Geography and Power in International Politics', 'planned', 'foundations', 1, 'foundation', 'Classical geopolitics; critical geography; historical examples', 'Geography and power foundation.'),
('balance-power-hegemony-multipolarity', 'Balance of Power Hegemony and Multipolarity', 'planned', 'foundations', 1, 'foundation', 'IR theory; historical cases; global order scholarship', 'Conceptual global order article.'),
('realism-liberal-institutionalism-global-order', 'Realism Liberal Institutionalism and Theories of Global Order', 'planned', 'foundations', 2, 'theory', 'Waltz; Keohane; Nye; Mearsheimer; constructivist and critical perspectives', 'Theory comparison article.'),
('empire-colonialism-geopolitical-order', 'Empire Colonialism and the Historical Making of Geopolitical Order', 'planned', 'critical', 1, 'critical', 'Imperial history; postcolonial scholarship; world-systems analysis', 'Historical injustice and global hierarchy.'),
('nonalignment-strategic-autonomy-global-south', 'Nonalignment Strategic Autonomy and the Politics of the Global South', 'planned', 'critical', 1, 'critical', 'Bandung; Non-Aligned Movement; Global South diplomacy', 'Autonomy under unequal order.'),
('international-organizations-global-governance', 'International Organizations and Global Governance', 'planned', 'institutions', 1, 'institutional', 'UN; IMF; World Bank; WTO; regional organizations', 'Core institutional article.'),
('united-nations-system-multilateral-diplomacy', 'The United Nations System and Multilateral Diplomacy', 'planned', 'institutions', 1, 'institutional', 'UN Charter; UN organs; peacekeeping; development agencies', 'UN system article.'),
('international-law-institutional-authority', 'International Law and Institutional Authority', 'planned', 'institutions', 1, 'institutional', 'International law sources; institutions; courts; compliance', 'Bridge to International Law pillar.'),
('economic-statecraft-global-trade-systems', 'Economic Statecraft and Global Trade Systems', 'planned', 'economic', 1, 'substantive', 'Trade policy; sanctions; industrial policy; WTO', 'Economic statecraft.'),
('technology-competition-strategic-innovation', 'Technology Competition and Strategic Innovation', 'planned', 'technology', 1, 'substantive', 'Industrial policy; innovation systems; technology strategy', 'Technology competition.'),
('geopolitics-digital-infrastructure', 'Geopolitics of Digital Infrastructure', 'planned', 'technology', 1, 'substantive', 'Undersea cables; cloud; satellites; telecom; cyber', 'Digital infrastructure article.'),
('energy-security-resource-geopolitics', 'Energy Security and Resource Geopolitics', 'planned', 'resources', 1, 'substantive', 'IEA; energy markets; pipelines; transition materials', 'Energy and resource foundation.'),
('alliance-systems-collective-security', 'Alliance Systems and Collective Security', 'planned', 'security', 1, 'substantive', 'NATO; UN Charter; alliance theory', 'Alliances and collective security.'),
('nuclear-deterrence-strategic-stability', 'Nuclear Deterrence and Strategic Stability', 'planned', 'security', 1, 'substantive', 'Arms control; nuclear strategy; SIPRI', 'Nuclear strategy article.'),
('future-global-order-fragmentation', 'The Future of Global Order in an Age of Fragmentation', 'planned', 'synthesis', 1, 'synthesis', 'Multipolarity; institutions; ecological stress; technology rivalry', 'Capstone article.');

INSERT OR REPLACE INTO source_register
(source_key, title, institution_or_author, year, source_type, official_url, notes)
VALUES
('un_home', 'United Nations', 'United Nations', 'n.d.', 'official_institution', 'https://www.un.org/en/', 'Core multilateral institution.'),
('world_bank_home', 'World Bank', 'World Bank', 'n.d.', 'official_institution', 'https://www.worldbank.org/', 'Development finance institution and data source.'),
('imf_home', 'International Monetary Fund', 'International Monetary Fund', 'n.d.', 'official_institution', 'https://www.imf.org/en/Home', 'Global financial institution.'),
('wto_home', 'World Trade Organization', 'World Trade Organization', 'n.d.', 'official_institution', 'https://www.wto.org/', 'Global trade institution.'),
('nato_home', 'North Atlantic Treaty Organization', 'NATO', 'n.d.', 'official_institution', 'https://www.nato.int/', 'Transatlantic collective defense alliance.'),
('au_home', 'African Union', 'African Union', 'n.d.', 'official_institution', 'https://au.int/', 'African continental organization.'),
('asean_home', 'ASEAN', 'Association of Southeast Asian Nations', 'n.d.', 'official_institution', 'https://asean.org/', 'Southeast Asian regional organization.'),
('unctad_home', 'UNCTAD', 'United Nations Conference on Trade and Development', 'n.d.', 'official_institution', 'https://unctad.org/', 'Trade and development institution.'),
('undp_home', 'United Nations Development Programme', 'United Nations Development Programme', 'n.d.', 'official_institution', 'https://www.undp.org/', 'Development and human development source.'),
('sipri_home', 'SIPRI', 'Stockholm International Peace Research Institute', 'n.d.', 'research_institute', 'https://www.sipri.org/', 'Arms, security, military expenditure, and peace research.'),
('iea_home', 'International Energy Agency', 'International Energy Agency', 'n.d.', 'official_data_source', 'https://www.iea.org/', 'Energy data and policy analysis.'),
('agnew_geopolitics', 'Geopolitics: Re-Visioning World Politics', 'John Agnew', '2003', 'scholarly_book', 'https://www.routledge.com/Geopolitics-Re-Visioning-World-Politics/Agnew/p/book/9780415310084', 'Critical and conceptual geopolitics.'),
('dodds_geopolitics_vsi', 'Geopolitics: A Very Short Introduction', 'Klaus Dodds', '2019', 'scholarly_book', 'https://global.oup.com/academic/product/geopolitics-a-very-short-introduction-9780198830764', 'Introductory geopolitics.'),
('keohane_nye_power_interdependence', 'Power and Interdependence', 'Robert O. Keohane and Joseph S. Nye', '2012', 'scholarly_book', 'https://www.pearson.com/en-us/subject-catalog/p/power-and-interdependence/P200000003900', 'Interdependence and international institutions.'),
('mearsheimer_tragedy', 'The Tragedy of Great Power Politics', 'John J. Mearsheimer', '2014', 'scholarly_book', 'https://wwnorton.com/books/9780393349276', 'Offensive realism and great power politics.'),
('otuathail_critical_geopolitics', 'Critical Geopolitics: The Politics of Writing Global Space', 'Gerard Toal', '1996', 'scholarly_book', 'https://www.upress.umn.edu/book-division/books/critical-geopolitics', 'Critical geopolitics.'),
('wallerstein_world_systems', 'World-Systems Analysis: An Introduction', 'Immanuel Wallerstein', '2004', 'scholarly_book', 'https://www.dukeupress.edu/world-systems-analysis', 'World-systems theory.'),
('waltz_theory_international_politics', 'Theory of International Politics', 'Kenneth N. Waltz', '1979', 'scholarly_book', 'https://www.waveland.com/browse.php?t=384', 'Structural realism.');
