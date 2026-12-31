SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

-- *not* creating schema, since initdb creates it


--
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA public;


--
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pg_stat_statements IS 'track execution statistics of all SQL statements executed';


--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- Name: activity_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.activity_type AS ENUM (
    'color_war',
    'auction',
    'selling',
    'buying',
    'breeding',
    'claiming',
    'entering',
    'redeem'
);


--
-- Name: birth_events; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.birth_events AS ENUM (
    'twins_alive',
    'twins_death',
    'stillborn',
    'death',
    'birth'
);


--
-- Name: breed_rankings; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.breed_rankings AS ENUM (
    'bronze',
    'silver',
    'gold',
    'platinum'
);


--
-- Name: breed_record; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.breed_record AS ENUM (
    'none',
    'bronze',
    'silver',
    'gold',
    'platinum'
);


--
-- Name: breeders_series_types; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.breeders_series_types AS ENUM (
    '2yo_dirt',
    '2yo_filly_dirt',
    '2yo_turf',
    '2yo_filly_turf',
    '3yo_dirt',
    '3yo_filly_dirt',
    '3yo_turf',
    '3yo_filly_turf',
    '4yo_dirt',
    '4yo_mare_dirt',
    '4yo_turf',
    '4yo_mare_turf',
    'steeplechase',
    'steeplechase_filly'
);


--
-- Name: breeding_statuses; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.breeding_statuses AS ENUM (
    'pending',
    'approved',
    'bred',
    'denied'
);


--
-- Name: budget_activity_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.budget_activity_type AS ENUM (
    'sold_horse',
    'bought_horse',
    'bred_mare',
    'bred_stud',
    'claimed_horse',
    'entered_race',
    'shipped_horse',
    'race_winnings',
    'jockey_fee',
    'nominated_racehorse',
    'nominated_stallion',
    'boarded_horse',
    'opening_balance',
    'paid_tax',
    'handicapping_races',
    'nominated_breeders_series',
    'consigned_auction',
    'leased_horse',
    'color_war',
    'activity_points',
    'donation',
    'won_breeders_series',
    'misc'
);


--
-- Name: eclipse_award_categories; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.eclipse_award_categories AS ENUM (
    '2yo_colt',
    '2yo_filly',
    '3yo_colt',
    '3yo_filly',
    'older_horse',
    'older_mare',
    'sprinter',
    'classic',
    'endurance',
    'turf_horse',
    'turf_mare',
    'sc_colt',
    'sc_filly',
    'sc_horse',
    'sc_mare',
    'horse',
    'stable',
    'breeder',
    'sire'
);


--
-- Name: future_entry_errors; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.future_entry_errors AS ENUM (
    'race_full',
    'not_at_track',
    'already_entered',
    'not_qualified',
    'max_entries',
    'cannot_afford_shipping',
    'cannot_ship_in_time',
    'cannot_afford_entry',
    'energy_too_low',
    'too_few_days_since_last_race',
    'too_few_days_since_last_injury',
    'too_few_rest_days',
    'too_few_workouts'
);


--
-- Name: future_entry_statuses; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.future_entry_statuses AS ENUM (
    'entered',
    'errored',
    'skipped'
);


--
-- Name: future_event_types; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.future_event_types AS ENUM (
    'retire',
    'die',
    'nominate'
);


--
-- Name: horse_color; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.horse_color AS ENUM (
    'bay',
    'black',
    'blood_bay',
    'blue_roan',
    'brown',
    'chestnut',
    'dapple_grey',
    'dark_bay',
    'dark_grey',
    'flea_bitten_grey',
    'grey',
    'light_bay',
    'light_chestnut',
    'light_grey',
    'liver_chestnut',
    'mahogany_bay',
    'red_chestnut',
    'strawberry_roan'
);


--
-- Name: horse_event_types; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.horse_event_types AS ENUM (
    'gelded',
    'switched_to_sc',
    'retired_racing',
    'retired_breeding'
);


--
-- Name: horse_face_marking; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.horse_face_marking AS ENUM (
    'bald_face',
    'blaze',
    'snip',
    'star',
    'star_snip',
    'star_stripe',
    'star_stripe_snip',
    'stripe',
    'stripe_snip'
);


--
-- Name: horse_gender; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.horse_gender AS ENUM (
    'colt',
    'filly',
    'mare',
    'stallion',
    'gelding'
);


--
-- Name: horse_leg_marking; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.horse_leg_marking AS ENUM (
    'coronet',
    'ermine',
    'sock',
    'stocking'
);


--
-- Name: horse_states; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.horse_states AS ENUM (
    'active',
    'retired',
    'unborn',
    'deceased'
);


--
-- Name: horse_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.horse_status AS ENUM (
    'unborn',
    'weanling',
    'yearling',
    'racehorse',
    'broodmare',
    'stud',
    'retired',
    'retired_broodmare',
    'retired_stud',
    'deceased'
);


--
-- Name: injury_types; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.injury_types AS ENUM (
    'heat',
    'swelling',
    'cut',
    'limping',
    'overheat',
    'bowed tendon',
    'broken leg',
    'heart attack'
);


--
-- Name: jockey_gender; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.jockey_gender AS ENUM (
    'male',
    'female'
);


--
-- Name: jockey_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.jockey_status AS ENUM (
    'apprentice',
    'veteran',
    'retired'
);


--
-- Name: jockey_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.jockey_type AS ENUM (
    'flat',
    'jump'
);


--
-- Name: legs; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.legs AS ENUM (
    'LF',
    'RF',
    'LH',
    'RH'
);


--
-- Name: race_age; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.race_age AS ENUM (
    '2',
    '2+',
    '3',
    '3+',
    '4',
    '4+'
);


--
-- Name: race_grade; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.race_grade AS ENUM (
    'Ungraded',
    'Grade 3',
    'Grade 2',
    'Grade 1'
);


--
-- Name: race_result_types; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.race_result_types AS ENUM (
    'dirt',
    'turf',
    'steeplechase'
);


--
-- Name: race_splits; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.race_splits AS ENUM (
    '4Q',
    '2F'
);


--
-- Name: race_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.race_type AS ENUM (
    'maiden',
    'claiming',
    'starter_allowance',
    'nw1_allowance',
    'nw2_allowance',
    'nw3_allowance',
    'allowance',
    'stakes'
);


--
-- Name: racehorse_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.racehorse_type AS ENUM (
    'flat',
    'jump'
);


--
-- Name: racing_style; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.racing_style AS ENUM (
    'leading',
    'off_pace',
    'midpack',
    'closing'
);


--
-- Name: season_list; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.season_list AS ENUM (
    'winter',
    'spring',
    'summer',
    'fall'
);


--
-- Name: shipping_mode; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.shipping_mode AS ENUM (
    'road',
    'air'
);


--
-- Name: shipping_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.shipping_type AS ENUM (
    'track_to_track',
    'farm_to_track',
    'track_to_farm'
);


--
-- Name: track_condition; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.track_condition AS ENUM (
    'fast',
    'good',
    'slow',
    'wet'
);


--
-- Name: track_surface; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.track_surface AS ENUM (
    'dirt',
    'turf',
    'steeplechase'
);


--
-- Name: user_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.user_status AS ENUM (
    'pending',
    'active',
    'deleted',
    'banned'
);


--
-- Name: workout_activity_types; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.workout_activity_types AS ENUM (
    'walk',
    'jog',
    'canter',
    'gallop',
    'breeze'
);


--
-- Name: workout_stat_types; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.workout_stat_types AS ENUM (
    'bolt',
    'confidence',
    'cooperate',
    'dump',
    'energy',
    'equipment',
    'fight',
    'fitness',
    'happy',
    'jumps',
    'natural_energy',
    'pissy',
    'ratability',
    'spook',
    'stamina',
    'style',
    'weight',
    'xp'
);


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: active_storage_attachments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.active_storage_attachments (
    id uuid DEFAULT public.gen_random_uuid() NOT NULL,
    name character varying NOT NULL,
    record_type character varying NOT NULL,
    record_id uuid NOT NULL,
    blob_id uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: active_storage_blobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.active_storage_blobs (
    id uuid DEFAULT public.gen_random_uuid() NOT NULL,
    key character varying NOT NULL,
    filename character varying NOT NULL,
    content_type character varying,
    metadata text,
    service_name character varying NOT NULL,
    byte_size bigint NOT NULL,
    checksum character varying,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: active_storage_variant_records; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.active_storage_variant_records (
    id uuid DEFAULT public.gen_random_uuid() NOT NULL,
    blob_id uuid NOT NULL,
    variation_digest character varying NOT NULL
);


--
-- Name: activity_points; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.activity_points (
    id bigint NOT NULL,
    activity_type public.activity_type NOT NULL,
    amount integer DEFAULT 0 NOT NULL,
    balance bigint DEFAULT 0 NOT NULL,
    budget_id bigint,
    legacy_stable_id integer DEFAULT 0 NOT NULL,
    stable_id bigint NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: COLUMN activity_points.activity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.activity_points.activity_type IS 'color_war, auction, selling, buying, breeding, claiming, entering, redeem';


--
-- Name: activity_points_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.activity_points_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: activity_points_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.activity_points_id_seq OWNED BY public.activity_points.id;


--
-- Name: race_result_horses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.race_result_horses (
    id bigint NOT NULL,
    race_id bigint NOT NULL,
    horse_id bigint NOT NULL,
    legacy_horse_id integer DEFAULT 0 NOT NULL,
    post_parade integer DEFAULT 1 NOT NULL,
    finish_position integer DEFAULT 1 NOT NULL,
    positions character varying NOT NULL,
    margins character varying NOT NULL,
    fractions character varying,
    jockey_id bigint,
    equipment integer DEFAULT 0 NOT NULL,
    odd_id bigint,
    speed_factor integer DEFAULT 0 NOT NULL,
    weight integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    stable_id bigint,
    earnings integer DEFAULT 0 NOT NULL,
    points integer DEFAULT 0 NOT NULL
);


--
-- Name: race_results; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.race_results (
    id bigint NOT NULL,
    date date NOT NULL,
    number integer DEFAULT 1 NOT NULL,
    race_type public.race_type DEFAULT 'maiden'::public.race_type NOT NULL,
    age public.race_age DEFAULT '2'::public.race_age NOT NULL,
    male_only boolean DEFAULT false NOT NULL,
    female_only boolean DEFAULT false NOT NULL,
    distance numeric(3,1) DEFAULT 5.0 NOT NULL,
    grade public.race_grade,
    surface_id bigint NOT NULL,
    condition public.track_condition,
    name character varying,
    purse bigint DEFAULT 0 NOT NULL,
    claiming_price integer,
    split public.race_splits,
    time_in_seconds numeric(7,3) DEFAULT 0.0 NOT NULL,
    slug character varying,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    horses_count integer DEFAULT 0 NOT NULL
);


--
-- Name: COLUMN race_results.race_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.race_results.race_type IS 'maiden, claiming, starter_allowance, nw1_allowance, nw2_allowance, nw3_allowance, allowance, stakes';


--
-- Name: COLUMN race_results.age; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.race_results.age IS '2, 2+, 3, 3+, 4, 4+';


--
-- Name: COLUMN race_results.grade; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.race_results.grade IS 'Ungraded, Grade 3, Grade 2, Grade 1';


--
-- Name: COLUMN race_results.condition; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.race_results.condition IS 'fast, good, slow, wet';


--
-- Name: COLUMN race_results.split; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.race_results.split IS '4Q, 2F';


--
-- Name: track_surfaces; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.track_surfaces (
    id bigint NOT NULL,
    surface public.track_surface DEFAULT 'dirt'::public.track_surface NOT NULL,
    condition public.track_condition DEFAULT 'fast'::public.track_condition NOT NULL,
    racetrack_id bigint NOT NULL,
    banking integer NOT NULL,
    jumps integer DEFAULT 0 NOT NULL,
    length integer NOT NULL,
    turn_distance integer NOT NULL,
    turn_to_finish_length integer NOT NULL,
    width integer NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: COLUMN track_surfaces.surface; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.track_surfaces.surface IS 'dirt, turf, steeplechase';


--
-- Name: COLUMN track_surfaces.condition; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.track_surfaces.condition IS 'fast, good, slow, wet';


--
-- Name: race_records; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.race_records AS
 SELECT rr.horse_id,
    (date_part('Year'::text, r.date))::integer AS year,
    ts.surface,
    (count(rr.id))::integer AS starts,
    (sum(
        CASE
            WHEN (r.race_type = 'stakes'::public.race_type) THEN 1
            ELSE 0
        END))::integer AS stakes_starts,
    (sum(
        CASE rr.finish_position
            WHEN 1 THEN 1
            ELSE 0
        END))::integer AS wins,
    (sum(
        CASE
            WHEN ((r.race_type = 'stakes'::public.race_type) AND (rr.finish_position = 1)) THEN 1
            ELSE 0
        END))::integer AS stakes_wins,
    (sum(
        CASE rr.finish_position
            WHEN 2 THEN 1
            ELSE 0
        END))::integer AS seconds,
    (sum(
        CASE
            WHEN ((r.race_type = 'stakes'::public.race_type) AND (rr.finish_position = 2)) THEN 1
            ELSE 0
        END))::integer AS stakes_seconds,
    (sum(
        CASE rr.finish_position
            WHEN 3 THEN 1
            ELSE 0
        END))::integer AS thirds,
    (sum(
        CASE
            WHEN ((r.race_type = 'stakes'::public.race_type) AND (rr.finish_position = 3)) THEN 1
            ELSE 0
        END))::integer AS stakes_thirds,
    (sum(
        CASE rr.finish_position
            WHEN 4 THEN 1
            ELSE 0
        END))::integer AS fourths,
    (sum(
        CASE
            WHEN ((r.race_type = 'stakes'::public.race_type) AND (rr.finish_position = 4)) THEN 1
            ELSE 0
        END))::integer AS stakes_fourths,
    sum(rr.earnings) AS earnings,
    (sum(rr.points))::integer AS points
   FROM ((public.race_result_horses rr
     LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
     LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
  GROUP BY rr.horse_id, (date_part('Year'::text, r.date)), ts.surface
  WITH NO DATA;


--
-- Name: annual_race_records; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.annual_race_records AS
 SELECT horse_id,
    year,
    (sum(starts))::integer AS starts,
    (sum(stakes_starts))::integer AS stakes_starts,
    (sum(wins))::integer AS wins,
    (sum(stakes_wins))::integer AS stakes_wins,
    (sum(seconds))::integer AS seconds,
    (sum(stakes_seconds))::integer AS stakes_seconds,
    (sum(thirds))::integer AS thirds,
    (sum(stakes_thirds))::integer AS stakes_thirds,
    (sum(fourths))::integer AS fourths,
    (sum(stakes_fourths))::integer AS stakes_fourths,
    sum(points) AS points,
    (sum(earnings))::bigint AS earnings
   FROM public.race_records
  GROUP BY horse_id, year
  WITH NO DATA;


--
-- Name: ar_internal_metadata; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ar_internal_metadata (
    key character varying NOT NULL,
    value character varying,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone NOT NULL
);


--
-- Name: auction_bids; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auction_bids (
    id bigint NOT NULL,
    auction_id bigint NOT NULL,
    bidder_id bigint NOT NULL,
    comment text,
    current_bid integer DEFAULT 0 NOT NULL,
    notify_if_outbid boolean DEFAULT false NOT NULL,
    horse_id bigint NOT NULL,
    maximum_bid integer,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    current_high_bid boolean DEFAULT false NOT NULL,
    bid_at timestamp(6) with time zone DEFAULT now() NOT NULL
);


--
-- Name: auction_bids_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.auction_bids_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: auction_bids_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.auction_bids_id_seq OWNED BY public.auction_bids.id;


--
-- Name: auction_consignment_configs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auction_consignment_configs (
    id bigint NOT NULL,
    auction_id bigint NOT NULL,
    horse_type character varying NOT NULL,
    maximum_age integer DEFAULT 0 NOT NULL,
    minimum_age integer DEFAULT 0 NOT NULL,
    minimum_count integer DEFAULT 0 NOT NULL,
    stakes_quality boolean DEFAULT false NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: auction_consignment_configs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.auction_consignment_configs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: auction_consignment_configs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.auction_consignment_configs_id_seq OWNED BY public.auction_consignment_configs.id;


--
-- Name: auction_horses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auction_horses (
    id bigint NOT NULL,
    auction_id bigint NOT NULL,
    comment text,
    horse_id bigint NOT NULL,
    maximum_price integer,
    reserve_price integer,
    sold_at timestamp with time zone,
    public_id character varying(12),
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    slug character varying,
    seller_id bigint,
    buyer_id bigint
);


--
-- Name: auction_horses_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.auction_horses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: auction_horses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.auction_horses_id_seq OWNED BY public.auction_horses.id;


--
-- Name: auctions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auctions (
    id bigint NOT NULL,
    auctioneer_id bigint NOT NULL,
    broodmare_allowed boolean DEFAULT false NOT NULL,
    end_time timestamp with time zone NOT NULL,
    horse_purchase_cap_per_stable integer,
    hours_until_sold integer DEFAULT 12 NOT NULL,
    outside_horses_allowed boolean DEFAULT false NOT NULL,
    racehorse_allowed_2yo boolean DEFAULT false NOT NULL,
    racehorse_allowed_3yo boolean DEFAULT false NOT NULL,
    racehorse_allowed_older boolean DEFAULT false NOT NULL,
    reserve_pricing_allowed boolean DEFAULT false NOT NULL,
    spending_cap_per_stable integer,
    stallion_allowed boolean DEFAULT false NOT NULL,
    start_time timestamp with time zone NOT NULL,
    title character varying(500) NOT NULL,
    weanling_allowed boolean DEFAULT false NOT NULL,
    yearling_allowed boolean DEFAULT false NOT NULL,
    public_id character varying(12),
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    slug character varying,
    horses_count integer DEFAULT 0 NOT NULL,
    sold_horses_count integer DEFAULT 0 NOT NULL,
    pending_sales_count integer DEFAULT 0 NOT NULL
);


--
-- Name: auctions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.auctions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: auctions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.auctions_id_seq OWNED BY public.auctions.id;


--
-- Name: boardings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.boardings (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    horse_id bigint NOT NULL,
    location_id bigint NOT NULL,
    start_date date NOT NULL,
    end_date date,
    days integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: breeders_cup_nominations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.breeders_cup_nominations (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    effective_year integer,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: horses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.horses (
    id bigint NOT NULL,
    public_id character varying(12),
    name character varying(18),
    slug character varying,
    date_of_birth date NOT NULL,
    date_of_death date,
    age integer DEFAULT 0 NOT NULL,
    gender public.horse_gender NOT NULL,
    sire_id bigint,
    dam_id bigint,
    owner_id bigint NOT NULL,
    breeder_id bigint NOT NULL,
    legacy_id integer,
    location_bred_id bigint NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    leaser_id bigint,
    manager_id bigint,
    title_abbr character varying,
    dosage_abbr character varying,
    type character varying DEFAULT 'Horses::Horse::Foal'::character varying,
    state public.horse_states DEFAULT 'active'::public.horse_states
);


--
-- Name: COLUMN horses.gender; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.horses.gender IS 'colt, filly, mare, stallion, gelding';


--
-- Name: COLUMN horses.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.horses.type IS 'Racehorse,Broodmare,Stud,Foal';


--
-- Name: COLUMN horses.state; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.horses.state IS 'active,retired,unborn,deceased';


--
-- Name: race_options; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.race_options (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    racehorse_type public.racehorse_type,
    minimum_distance numeric(3,1) DEFAULT 5.0 NOT NULL,
    maximum_distance numeric(3,1) DEFAULT 24.0 NOT NULL,
    calculated_minimum_distance numeric(3,1) DEFAULT 24.0 NOT NULL,
    calculated_maximum_distance numeric(3,1) DEFAULT 5.0 NOT NULL,
    runs_on_dirt boolean DEFAULT true NOT NULL,
    runs_on_turf boolean DEFAULT true NOT NULL,
    trains_on_dirt boolean DEFAULT true NOT NULL,
    trains_on_turf boolean DEFAULT true NOT NULL,
    trains_on_jumps boolean DEFAULT false NOT NULL,
    first_jockey_id bigint,
    second_jockey_id bigint,
    third_jockey_id bigint,
    racing_style public.racing_style,
    equipment integer DEFAULT 0 NOT NULL,
    note_for_next_race text,
    next_race_note_created_at timestamp(6) with time zone,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    never_switch_to_jumps boolean DEFAULT false NOT NULL,
    rest_date_for_racing date,
    rest_date_for_workouts date
);


--
-- Name: COLUMN race_options.racehorse_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.race_options.racehorse_type IS 'flat,jump';


--
-- Name: COLUMN race_options.racing_style; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.race_options.racing_style IS 'leading,off_pace,midpack,closing';


--
-- Name: race_schedules; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.race_schedules (
    id bigint NOT NULL,
    day_number integer DEFAULT 1 NOT NULL,
    date date NOT NULL,
    number integer DEFAULT 1 NOT NULL,
    race_type public.race_type DEFAULT 'maiden'::public.race_type NOT NULL,
    age public.race_age DEFAULT '2'::public.race_age NOT NULL,
    male_only boolean DEFAULT false NOT NULL,
    female_only boolean DEFAULT false NOT NULL,
    distance numeric(3,1) DEFAULT 5.0 NOT NULL,
    grade public.race_grade,
    surface_id bigint NOT NULL,
    name character varying,
    purse bigint DEFAULT 0 NOT NULL,
    claiming_price integer,
    qualification_required boolean DEFAULT false NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    entries_count integer DEFAULT 0 NOT NULL,
    requires_qualification boolean DEFAULT false NOT NULL
);


--
-- Name: COLUMN race_schedules.race_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.race_schedules.race_type IS 'maiden, claiming, starter_allowance, nw1_allowance, nw2_allowance, nw3_allowance, allowance, stakes';


--
-- Name: COLUMN race_schedules.age; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.race_schedules.age IS '2, 2+, 3, 3+, 4, 4+';


--
-- Name: COLUMN race_schedules.grade; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.race_schedules.grade IS 'Ungraded, Grade 3, Grade 2, Grade 1';


--
-- Name: supplemental_breeders_cup_nominations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.supplemental_breeders_cup_nominations (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    race_id bigint NOT NULL,
    year integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: breeders_cup_classic_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_classic_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(starts.races, (0)::bigint) AS starts,
    COALESCE(stakes.races, (0)::bigint) AS stakes_starts,
    COALESCE(stakes_win.races, (0)::bigint) AS stakes_wins,
    COALESCE(stakes_second.races, (0)::bigint) AS stakes_seconds,
    COALESCE(stakes_third.races, (0)::bigint) AS stakes_thirds,
    COALESCE(allowance.races, (0)::bigint) AS allowance_wins,
    COALESCE(starts.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM ((((((((((public.horses h
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            sum(rr.points) AS points,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 8.0) AND (r.distance <= 12.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) starts ON ((h.id = starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 8.0) AND (r.distance <= 12.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes ON ((h.id = stakes.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 8.0) AND (r.distance <= 12.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_win ON ((h.id = stakes_win.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 8.0) AND (r.distance <= 12.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_second ON ((h.id = stakes_second.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 8.0) AND (r.distance <= 12.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_third ON ((h.id = stakes_third.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 8.0) AND (r.distance <= 12.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance ON ((h.id = allowance.horse_id)))
  WHERE ((h.age > 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup Classic'::text))) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (COALESCE(starts.races, (0)::bigint) > 0) AND ((((COALESCE(stakes_win.races, (0)::bigint) + COALESCE(stakes_second.races, (0)::bigint)) + COALESCE(stakes_third.races, (0)::bigint)) + COALESCE(allowance.races, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_cup_dirt_mile_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_dirt_mile_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(starts.races, (0)::bigint) AS starts,
    COALESCE(stakes.races, (0)::bigint) AS stakes_starts,
    COALESCE(stakes_win.races, (0)::bigint) AS stakes_wins,
    COALESCE(stakes_second.races, (0)::bigint) AS stakes_seconds,
    COALESCE(stakes_third.races, (0)::bigint) AS stakes_thirds,
    COALESCE(allowance.races, (0)::bigint) AS allowance_wins,
    COALESCE(starts.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM ((((((((((public.horses h
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            sum(rr.points) AS points,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 6.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) starts ON ((h.id = starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 6.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes ON ((h.id = stakes.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 6.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_win ON ((h.id = stakes_win.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 6.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_second ON ((h.id = stakes_second.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 6.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_third ON ((h.id = stakes_third.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 6.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance ON ((h.id = allowance.horse_id)))
  WHERE ((h.age > 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup Dirt Mile'::text))) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (COALESCE(starts.races, (0)::bigint) > 0) AND ((((COALESCE(stakes_win.races, (0)::bigint) + COALESCE(stakes_second.races, (0)::bigint)) + COALESCE(stakes_third.races, (0)::bigint)) + COALESCE(allowance.races, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_cup_distaff_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_distaff_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(starts.races, (0)::bigint) AS starts,
    COALESCE(stakes.races, (0)::bigint) AS stakes_starts,
    COALESCE(stakes_win.races, (0)::bigint) AS stakes_wins,
    COALESCE(stakes_second.races, (0)::bigint) AS stakes_seconds,
    COALESCE(stakes_third.races, (0)::bigint) AS stakes_thirds,
    COALESCE(allowance.races, (0)::bigint) AS allowance_wins,
    COALESCE(starts.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM ((((((((((public.horses h
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            sum(rr.points) AS points,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 5.0) AND (r.distance <= 15.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) starts ON ((h.id = starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 5.0) AND (r.distance <= 15.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes ON ((h.id = stakes.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 5.0) AND (r.distance <= 15.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_win ON ((h.id = stakes_win.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 5.0) AND (r.distance <= 15.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_second ON ((h.id = stakes_second.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 5.0) AND (r.distance <= 15.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_third ON ((h.id = stakes_third.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 5.0) AND (r.distance <= 15.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance ON ((h.id = allowance.horse_id)))
  WHERE ((h.age > 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['filly'::public.horse_gender, 'mare'::public.horse_gender])) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup Distaff'::text))) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (COALESCE(starts.races, (0)::bigint) > 0) AND ((((COALESCE(stakes_win.races, (0)::bigint) + COALESCE(stakes_second.races, (0)::bigint)) + COALESCE(stakes_third.races, (0)::bigint)) + COALESCE(allowance.races, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_cup_filly_mare_sprint_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_filly_mare_sprint_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(starts.races, (0)::bigint) AS starts,
    COALESCE(stakes.races, (0)::bigint) AS stakes_starts,
    COALESCE(stakes_win.races, (0)::bigint) AS stakes_wins,
    COALESCE(stakes_second.races, (0)::bigint) AS stakes_seconds,
    COALESCE(stakes_third.races, (0)::bigint) AS stakes_thirds,
    COALESCE(allowance.races, (0)::bigint) AS allowance_wins,
    COALESCE(starts.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM ((((((((((public.horses h
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            sum(rr.points) AS points,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) starts ON ((h.id = starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes ON ((h.id = stakes.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_win ON ((h.id = stakes_win.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_second ON ((h.id = stakes_second.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_third ON ((h.id = stakes_third.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance ON ((h.id = allowance.horse_id)))
  WHERE ((h.age > 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['filly'::public.horse_gender, 'mare'::public.horse_gender])) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup Filly & Mare Sprint'::text))) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (COALESCE(starts.races, (0)::bigint) > 0) AND ((((COALESCE(stakes_win.races, (0)::bigint) + COALESCE(stakes_second.races, (0)::bigint)) + COALESCE(stakes_third.races, (0)::bigint)) + COALESCE(allowance.races, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_cup_filly_mare_turf_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_filly_mare_turf_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(starts.races, (0)::bigint) AS starts,
    COALESCE(stakes.races, (0)::bigint) AS stakes_starts,
    COALESCE(stakes_win.races, (0)::bigint) AS stakes_wins,
    COALESCE(stakes_second.races, (0)::bigint) AS stakes_seconds,
    COALESCE(stakes_third.races, (0)::bigint) AS stakes_thirds,
    COALESCE(allowance.races, (0)::bigint) AS allowance_wins,
    COALESCE(starts.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM ((((((((((public.horses h
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            sum(rr.points) AS points,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 14.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) starts ON ((h.id = starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 14.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes ON ((h.id = stakes.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 14.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_win ON ((h.id = stakes_win.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 14.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_second ON ((h.id = stakes_second.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 14.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_third ON ((h.id = stakes_third.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 14.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance ON ((h.id = allowance.horse_id)))
  WHERE ((h.age > 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['filly'::public.horse_gender, 'mare'::public.horse_gender])) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup Filly & Mare Turf'::text))) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (COALESCE(starts.races, (0)::bigint) > 0) AND ((((COALESCE(stakes_win.races, (0)::bigint) + COALESCE(stakes_second.races, (0)::bigint)) + COALESCE(stakes_third.races, (0)::bigint)) + COALESCE(allowance.races, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_cup_juvenile_fillies_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_juvenile_fillies_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(dirt.starts, 0) AS starts,
    COALESCE(dirt.stakes_starts, 0) AS stakes_starts,
    COALESCE(dirt.stakes_wins, 0) AS stakes_wins,
    COALESCE(dirt.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(dirt.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(dirt.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM (((((public.horses h
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'dirt'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) dirt ON ((h.id = dirt.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'dirt'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age = 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = 'filly'::public.horse_gender) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup Juvenile Fillies'::text))) AND (COALESCE(dirt.starts, 0) > 0) AND ((((COALESCE(dirt.stakes_wins, 0) + COALESCE(dirt.stakes_seconds, 0)) + COALESCE(dirt.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_cup_juvenile_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_juvenile_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(dirt.starts, 0) AS starts,
    COALESCE(dirt.stakes_starts, 0) AS stakes_starts,
    COALESCE(dirt.stakes_wins, 0) AS stakes_wins,
    COALESCE(dirt.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(dirt.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(dirt.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM (((((public.horses h
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'dirt'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) dirt ON ((h.id = dirt.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'dirt'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age = 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['colt'::public.horse_gender, 'gelding'::public.horse_gender])) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup Juvenile'::text))) AND (COALESCE(dirt.starts, 0) > 0) AND ((((COALESCE(dirt.stakes_wins, 0) + COALESCE(dirt.stakes_seconds, 0)) + COALESCE(dirt.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_cup_juvenile_turf_fillies_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_juvenile_turf_fillies_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(turf.starts, 0) AS starts,
    COALESCE(turf.stakes_starts, 0) AS stakes_starts,
    COALESCE(turf.stakes_wins, 0) AS stakes_wins,
    COALESCE(turf.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(turf.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(turf.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM (((((public.horses h
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'turf'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) turf ON ((h.id = turf.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'turf'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age = 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = 'filly'::public.horse_gender) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup Juvenile Turf Fillies'::text))) AND (COALESCE(turf.starts, 0) > 0) AND ((((COALESCE(turf.stakes_wins, 0) + COALESCE(turf.stakes_seconds, 0)) + COALESCE(turf.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_cup_juvenile_turf_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_juvenile_turf_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(turf.starts, 0) AS starts,
    COALESCE(turf.stakes_starts, 0) AS stakes_starts,
    COALESCE(turf.stakes_wins, 0) AS stakes_wins,
    COALESCE(turf.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(turf.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(turf.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM (((((public.horses h
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'turf'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) turf ON ((h.id = turf.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'turf'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age = 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['colt'::public.horse_gender, 'gelding'::public.horse_gender])) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup Juvenile Turf'::text))) AND (COALESCE(turf.starts, 0) > 0) AND ((((COALESCE(turf.stakes_wins, 0) + COALESCE(turf.stakes_seconds, 0)) + COALESCE(turf.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_cup_mile_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_mile_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(starts.races, (0)::bigint) AS starts,
    COALESCE(stakes.races, (0)::bigint) AS stakes_starts,
    COALESCE(stakes_win.races, (0)::bigint) AS stakes_wins,
    COALESCE(stakes_second.races, (0)::bigint) AS stakes_seconds,
    COALESCE(stakes_third.races, (0)::bigint) AS stakes_thirds,
    COALESCE(allowance.races, (0)::bigint) AS allowance_wins,
    COALESCE(starts.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM ((((((((((public.horses h
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            sum(rr.points) AS points,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 6.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) starts ON ((h.id = starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 6.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes ON ((h.id = stakes.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 6.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_win ON ((h.id = stakes_win.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 6.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_second ON ((h.id = stakes_second.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 6.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_third ON ((h.id = stakes_third.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 6.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance ON ((h.id = allowance.horse_id)))
  WHERE ((h.age > 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup Mile'::text))) AND (COALESCE(starts.races, (0)::bigint) > 0) AND ((((COALESCE(stakes_win.races, (0)::bigint) + COALESCE(stakes_second.races, (0)::bigint)) + COALESCE(stakes_third.races, (0)::bigint)) + COALESCE(allowance.races, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_cup_nominations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.breeders_cup_nominations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: breeders_cup_nominations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.breeders_cup_nominations_id_seq OWNED BY public.breeders_cup_nominations.id;


--
-- Name: breeders_cup_potential_entries; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.breeders_cup_potential_entries (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    stable_id bigint NOT NULL,
    race_id bigint NOT NULL,
    record character varying NOT NULL,
    rank integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: breeders_cup_potential_entries_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.breeders_cup_potential_entries_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: breeders_cup_potential_entries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.breeders_cup_potential_entries_id_seq OWNED BY public.breeders_cup_potential_entries.id;


--
-- Name: breeders_cup_sc_classic_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_sc_classic_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(starts.races, (0)::bigint) AS starts,
    COALESCE(stakes.races, (0)::bigint) AS stakes_starts,
    COALESCE(stakes_win.races, (0)::bigint) AS stakes_wins,
    COALESCE(stakes_second.races, (0)::bigint) AS stakes_seconds,
    COALESCE(stakes_third.races, (0)::bigint) AS stakes_thirds,
    COALESCE(allowance.races, (0)::bigint) AS allowance_wins,
    COALESCE(starts.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM ((((((((((public.horses h
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            sum(rr.points) AS points,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 9.0) AND (r.distance <= 15.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) starts ON ((h.id = starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 9.0) AND (r.distance <= 15.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes ON ((h.id = stakes.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 9.0) AND (r.distance <= 15.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_win ON ((h.id = stakes_win.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 9.0) AND (r.distance <= 15.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_second ON ((h.id = stakes_second.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 9.0) AND (r.distance <= 15.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_third ON ((h.id = stakes_third.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 9.0) AND (r.distance <= 15.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance ON ((h.id = allowance.horse_id)))
  WHERE ((h.age > 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['colt'::public.horse_gender, 'stallion'::public.horse_gender, 'gelding'::public.horse_gender])) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup SC Classic'::text))) AND (ro.racehorse_type = 'jump'::public.racehorse_type) AND (COALESCE(starts.races, (0)::bigint) > 0) AND ((((COALESCE(stakes_win.races, (0)::bigint) + COALESCE(stakes_second.races, (0)::bigint)) + COALESCE(stakes_third.races, (0)::bigint)) + COALESCE(allowance.races, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_cup_sc_distaff_endurance_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_sc_distaff_endurance_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(starts.races, (0)::bigint) AS starts,
    COALESCE(stakes.races, (0)::bigint) AS stakes_starts,
    COALESCE(stakes_win.races, (0)::bigint) AS stakes_wins,
    COALESCE(stakes_second.races, (0)::bigint) AS stakes_seconds,
    COALESCE(stakes_third.races, (0)::bigint) AS stakes_thirds,
    COALESCE(allowance.races, (0)::bigint) AS allowance_wins,
    COALESCE(starts.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM ((((((((((public.horses h
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            sum(rr.points) AS points,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 24.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) starts ON ((h.id = starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 24.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes ON ((h.id = stakes.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 24.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_win ON ((h.id = stakes_win.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 24.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_second ON ((h.id = stakes_second.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 24.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_third ON ((h.id = stakes_third.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 24.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance ON ((h.id = allowance.horse_id)))
  WHERE ((h.age > 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['filly'::public.horse_gender, 'mare'::public.horse_gender])) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup SC Distaff Endurance'::text))) AND (ro.racehorse_type = 'jump'::public.racehorse_type) AND (COALESCE(starts.races, (0)::bigint) > 0) AND ((((COALESCE(stakes_win.races, (0)::bigint) + COALESCE(stakes_second.races, (0)::bigint)) + COALESCE(stakes_third.races, (0)::bigint)) + COALESCE(allowance.races, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_cup_sc_distaff_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_sc_distaff_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(starts.races, (0)::bigint) AS starts,
    COALESCE(stakes.races, (0)::bigint) AS stakes_starts,
    COALESCE(stakes_win.races, (0)::bigint) AS stakes_wins,
    COALESCE(stakes_second.races, (0)::bigint) AS stakes_seconds,
    COALESCE(stakes_third.races, (0)::bigint) AS stakes_thirds,
    COALESCE(allowance.races, (0)::bigint) AS allowance_wins,
    COALESCE(starts.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM ((((((((((public.horses h
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            sum(rr.points) AS points,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 7.0) AND (r.distance <= 16.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) starts ON ((h.id = starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 7.0) AND (r.distance <= 16.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes ON ((h.id = stakes.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 7.0) AND (r.distance <= 16.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_win ON ((h.id = stakes_win.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 7.0) AND (r.distance <= 16.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_second ON ((h.id = stakes_second.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 7.0) AND (r.distance <= 16.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_third ON ((h.id = stakes_third.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 7.0) AND (r.distance <= 16.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance ON ((h.id = allowance.horse_id)))
  WHERE ((h.age > 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['filly'::public.horse_gender, 'mare'::public.horse_gender])) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup SC Distaff'::text))) AND (ro.racehorse_type = 'jump'::public.racehorse_type) AND (COALESCE(starts.races, (0)::bigint) > 0) AND ((((COALESCE(stakes_win.races, (0)::bigint) + COALESCE(stakes_second.races, (0)::bigint)) + COALESCE(stakes_third.races, (0)::bigint)) + COALESCE(allowance.races, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_cup_sc_endurance_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_sc_endurance_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(starts.races, (0)::bigint) AS starts,
    COALESCE(stakes.races, (0)::bigint) AS stakes_starts,
    COALESCE(stakes_win.races, (0)::bigint) AS stakes_wins,
    COALESCE(stakes_second.races, (0)::bigint) AS stakes_seconds,
    COALESCE(stakes_third.races, (0)::bigint) AS stakes_thirds,
    COALESCE(allowance.races, (0)::bigint) AS allowance_wins,
    COALESCE(starts.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM ((((((((((public.horses h
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            sum(rr.points) AS points,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 14.0) AND (r.distance <= 24.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) starts ON ((h.id = starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 14.0) AND (r.distance <= 24.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes ON ((h.id = stakes.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 14.0) AND (r.distance <= 24.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_win ON ((h.id = stakes_win.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 14.0) AND (r.distance <= 24.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_second ON ((h.id = stakes_second.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 14.0) AND (r.distance <= 24.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_third ON ((h.id = stakes_third.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 14.0) AND (r.distance <= 24.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance ON ((h.id = allowance.horse_id)))
  WHERE ((h.age > 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['colt'::public.horse_gender, 'stallion'::public.horse_gender, 'gelding'::public.horse_gender])) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup SC Endurance'::text))) AND (ro.racehorse_type = 'jump'::public.racehorse_type) AND (COALESCE(starts.races, (0)::bigint) > 0) AND ((((COALESCE(stakes_win.races, (0)::bigint) + COALESCE(stakes_second.races, (0)::bigint)) + COALESCE(stakes_third.races, (0)::bigint)) + COALESCE(allowance.races, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_cup_sc_sprint_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_sc_sprint_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(starts.races, (0)::bigint) AS starts,
    COALESCE(stakes.races, (0)::bigint) AS stakes_starts,
    COALESCE(stakes_win.races, (0)::bigint) AS stakes_wins,
    COALESCE(stakes_second.races, (0)::bigint) AS stakes_seconds,
    COALESCE(stakes_third.races, (0)::bigint) AS stakes_thirds,
    COALESCE(allowance.races, (0)::bigint) AS allowance_wins,
    COALESCE(starts.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM ((((((((((public.horses h
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            sum(rr.points) AS points,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 5.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY rr.horse_id) starts ON ((h.id = starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 5.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY rr.horse_id) stakes ON ((h.id = stakes.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 5.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY rr.horse_id) stakes_win ON ((h.id = stakes_win.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 5.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY rr.horse_id) stakes_second ON ((h.id = stakes_second.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 5.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY rr.horse_id) stakes_third ON ((h.id = stakes_third.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'steeplechase'::public.track_surface) AND ((r.distance >= 5.0) AND (r.distance <= 10.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY rr.horse_id) allowance ON ((h.id = allowance.horse_id)))
  WHERE ((h.age > 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (ro.racehorse_type = 'jump'::public.racehorse_type) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup SC Sprint'::text))) AND (COALESCE(starts.races, (0)::bigint) > 0) AND ((((COALESCE(stakes_win.races, (0)::bigint) + COALESCE(stakes_second.races, (0)::bigint)) + COALESCE(stakes_third.races, (0)::bigint)) + COALESCE(allowance.races, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_cup_sprint_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_sprint_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(starts.races, (0)::bigint) AS starts,
    COALESCE(stakes.races, (0)::bigint) AS stakes_starts,
    COALESCE(stakes_win.races, (0)::bigint) AS stakes_wins,
    COALESCE(stakes_second.races, (0)::bigint) AS stakes_seconds,
    COALESCE(stakes_third.races, (0)::bigint) AS stakes_thirds,
    COALESCE(allowance.races, (0)::bigint) AS allowance_wins,
    COALESCE(starts.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM ((((((((((public.horses h
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            sum(rr.points) AS points,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) starts ON ((h.id = starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes ON ((h.id = stakes.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_win ON ((h.id = stakes_win.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_second ON ((h.id = stakes_second.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_third ON ((h.id = stakes_third.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'dirt'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance ON ((h.id = allowance.horse_id)))
  WHERE ((h.age > 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['colt'::public.horse_gender, 'stallion'::public.horse_gender, 'gelding'::public.horse_gender])) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup Sprint'::text))) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (COALESCE(starts.races, (0)::bigint) > 0) AND ((((COALESCE(stakes_win.races, (0)::bigint) + COALESCE(stakes_second.races, (0)::bigint)) + COALESCE(stakes_third.races, (0)::bigint)) + COALESCE(allowance.races, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_cup_turf_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_turf_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(starts.races, (0)::bigint) AS starts,
    COALESCE(stakes.races, (0)::bigint) AS stakes_starts,
    COALESCE(stakes_win.races, (0)::bigint) AS stakes_wins,
    COALESCE(stakes_second.races, (0)::bigint) AS stakes_seconds,
    COALESCE(stakes_third.races, (0)::bigint) AS stakes_thirds,
    COALESCE(allowance.races, (0)::bigint) AS allowance_wins,
    COALESCE(starts.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM ((((((((((public.horses h
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            sum(rr.points) AS points,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 14.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) starts ON ((h.id = starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 14.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes ON ((h.id = stakes.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 14.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_win ON ((h.id = stakes_win.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 14.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_second ON ((h.id = stakes_second.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 14.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_third ON ((h.id = stakes_third.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 10.0) AND (r.distance <= 14.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance ON ((h.id = allowance.horse_id)))
  WHERE ((h.age > 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup Turf'::text))) AND (COALESCE(starts.races, (0)::bigint) > 0) AND ((((COALESCE(stakes_win.races, (0)::bigint) + COALESCE(stakes_second.races, (0)::bigint)) + COALESCE(stakes_third.races, (0)::bigint)) + COALESCE(allowance.races, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_cup_turf_sprint_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_cup_turf_sprint_qualifiers AS
 SELECT h.id AS horse_id,
    COALESCE(starts.races, (0)::bigint) AS starts,
    COALESCE(stakes.races, (0)::bigint) AS stakes_starts,
    COALESCE(stakes_win.races, (0)::bigint) AS stakes_wins,
    COALESCE(stakes_second.races, (0)::bigint) AS stakes_seconds,
    COALESCE(stakes_third.races, (0)::bigint) AS stakes_thirds,
    COALESCE(allowance.races, (0)::bigint) AS allowance_wins,
    COALESCE(starts.points, (0)::bigint) AS points,
        CASE
            WHEN ((sbn.id IS NOT NULL) OR (bn.id IS NOT NULL)) THEN true
            ELSE false
        END AS nominated
   FROM ((((((((((public.horses h
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_cup_nominations bn ON ((h.id = bn.horse_id)))
     LEFT JOIN public.supplemental_breeders_cup_nominations sbn ON ((h.id = sbn.horse_id)))
     LEFT JOIN public.race_schedules rs ON ((sbn.race_id = rs.id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            sum(rr.points) AS points,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) starts ON ((h.id = starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes ON ((h.id = stakes.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_win ON ((h.id = stakes_win.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_second ON ((h.id = stakes_second.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) stakes_third ON ((h.id = stakes_third.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS races,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'turf'::public.track_surface) AND ((r.distance >= 4.0) AND (r.distance <= 8.0)) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* 'Breeders'' Cup%'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance ON ((h.id = allowance.horse_id)))
  WHERE ((h.age > 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND ((bn.effective_year IS NULL) OR ((bn.effective_year)::double precision <= date_part('Year'::text, CURRENT_DATE))) AND ((sbn.id IS NULL) OR (((sbn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND ((rs.name)::text = 'Breeders'' Cup Turf Sprint'::text))) AND (COALESCE(starts.races, (0)::bigint) > 0) AND ((((COALESCE(stakes_win.races, (0)::bigint) + COALESCE(stakes_second.races, (0)::bigint)) + COALESCE(stakes_third.races, (0)::bigint)) + COALESCE(allowance.races, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_series_nominations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.breeders_series_nominations (
    id bigint NOT NULL,
    stable_id bigint NOT NULL,
    series_type public.breeders_series_types,
    year integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: COLUMN breeders_series_nominations.series_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.breeders_series_nominations.series_type IS '2yo_dirt,2yo_filly_dirt,2yo_turf,2yo_filly_turf,3yo_dirt,3yo_filly_dirt,3yo_turf,3yo_filly_turf,4yo_dirt,4yo_mare_dirt,4yo_turf,4yo_mare_turf,steeplechase,steeplechase_filly';


--
-- Name: stables; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.stables (
    id bigint NOT NULL,
    name character varying NOT NULL,
    legacy_id integer,
    slug character varying,
    public_id character varying(12),
    available_balance bigint DEFAULT 0,
    total_balance bigint DEFAULT 0,
    last_online_at timestamp with time zone,
    description text,
    miles_from_track integer DEFAULT 1 NOT NULL,
    racetrack_id bigint,
    user_id bigint NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: breeders_series_2yo_dirt_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_series_2yo_dirt_qualifiers AS
 SELECT DISTINCT h.id AS horse_id,
    COALESCE(dirt.starts, 0) AS starts,
    COALESCE(dirt.stakes_starts, 0) AS stakes_starts,
    COALESCE(dirt.stakes_wins, 0) AS stakes_wins,
    COALESCE(dirt.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(dirt.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(dirt.points, (0)::bigint) AS points
   FROM (((((public.horses h
     LEFT JOIN public.stables b ON ((h.breeder_id = b.id)))
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_series_nominations bn ON ((b.id = bn.stable_id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'dirt'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) dirt ON ((h.id = dirt.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'dirt'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* '% Breeders'' Stakes'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age = 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['colt'::public.horse_gender, 'gelding'::public.horse_gender])) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (((bn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND (bn.series_type = '2yo_dirt'::public.breeders_series_types)) AND (COALESCE(dirt.starts, 0) > 0) AND ((((COALESCE(dirt.stakes_wins, 0) + COALESCE(dirt.stakes_seconds, 0)) + COALESCE(dirt.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_series_2yo_fillies_dirt_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_series_2yo_fillies_dirt_qualifiers AS
 SELECT DISTINCT h.id AS horse_id,
    COALESCE(dirt.starts, 0) AS starts,
    COALESCE(dirt.stakes_starts, 0) AS stakes_starts,
    COALESCE(dirt.stakes_wins, 0) AS stakes_wins,
    COALESCE(dirt.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(dirt.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(dirt.points, (0)::bigint) AS points
   FROM (((((public.horses h
     LEFT JOIN public.stables b ON ((h.breeder_id = b.id)))
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_series_nominations bn ON ((b.id = bn.stable_id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'dirt'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) dirt ON ((h.id = dirt.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'dirt'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* '% Breeders'' Stakes'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age = 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = 'filly'::public.horse_gender) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (((bn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND (bn.series_type = '2yo_filly_dirt'::public.breeders_series_types)) AND (COALESCE(dirt.starts, 0) > 0) AND ((((COALESCE(dirt.stakes_wins, 0) + COALESCE(dirt.stakes_seconds, 0)) + COALESCE(dirt.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_series_2yo_fillies_turf_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_series_2yo_fillies_turf_qualifiers AS
 SELECT DISTINCT h.id AS horse_id,
    COALESCE(turf.starts, 0) AS starts,
    COALESCE(turf.stakes_starts, 0) AS stakes_starts,
    COALESCE(turf.stakes_wins, 0) AS stakes_wins,
    COALESCE(turf.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(turf.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(turf.points, (0)::bigint) AS points
   FROM (((((public.horses h
     LEFT JOIN public.stables b ON ((h.breeder_id = b.id)))
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_series_nominations bn ON ((b.id = bn.stable_id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'turf'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) turf ON ((h.id = turf.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'turf'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* '% Breeders'' Stakes'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age = 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = 'filly'::public.horse_gender) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (((bn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND (bn.series_type = '2yo_filly_turf'::public.breeders_series_types)) AND (COALESCE(turf.starts, 0) > 0) AND ((((COALESCE(turf.stakes_wins, 0) + COALESCE(turf.stakes_seconds, 0)) + COALESCE(turf.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_series_2yo_turf_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_series_2yo_turf_qualifiers AS
 SELECT DISTINCT h.id AS horse_id,
    COALESCE(turf.starts, 0) AS starts,
    COALESCE(turf.stakes_starts, 0) AS stakes_starts,
    COALESCE(turf.stakes_wins, 0) AS stakes_wins,
    COALESCE(turf.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(turf.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(turf.points, (0)::bigint) AS points
   FROM (((((public.horses h
     LEFT JOIN public.stables b ON ((h.breeder_id = b.id)))
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_series_nominations bn ON ((b.id = bn.stable_id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'turf'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) turf ON ((h.id = turf.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'turf'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* '% Breeders'' Stakes'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age = 2) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['colt'::public.horse_gender, 'gelding'::public.horse_gender])) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (((bn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND (bn.series_type = '2yo_turf'::public.breeders_series_types)) AND (COALESCE(turf.starts, 0) > 0) AND ((((COALESCE(turf.stakes_wins, 0) + COALESCE(turf.stakes_seconds, 0)) + COALESCE(turf.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_series_3yo_dirt_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_series_3yo_dirt_qualifiers AS
 SELECT DISTINCT h.id AS horse_id,
    COALESCE(dirt.starts, 0) AS starts,
    COALESCE(dirt.stakes_starts, 0) AS stakes_starts,
    COALESCE(dirt.stakes_wins, 0) AS stakes_wins,
    COALESCE(dirt.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(dirt.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(dirt.points, (0)::bigint) AS points
   FROM (((((public.horses h
     LEFT JOIN public.stables b ON ((h.breeder_id = b.id)))
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_series_nominations bn ON ((b.id = bn.stable_id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'dirt'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) dirt ON ((h.id = dirt.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'dirt'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* '% Breeders'' Stakes'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age = 3) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['colt'::public.horse_gender, 'gelding'::public.horse_gender])) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (((bn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND (bn.series_type = '3yo_dirt'::public.breeders_series_types)) AND (COALESCE(dirt.starts, 0) > 0) AND ((((COALESCE(dirt.stakes_wins, 0) + COALESCE(dirt.stakes_seconds, 0)) + COALESCE(dirt.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_series_3yo_fillies_dirt_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_series_3yo_fillies_dirt_qualifiers AS
 SELECT DISTINCT h.id AS horse_id,
    COALESCE(dirt.starts, 0) AS starts,
    COALESCE(dirt.stakes_starts, 0) AS stakes_starts,
    COALESCE(dirt.stakes_wins, 0) AS stakes_wins,
    COALESCE(dirt.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(dirt.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(dirt.points, (0)::bigint) AS points
   FROM (((((public.horses h
     LEFT JOIN public.stables b ON ((h.breeder_id = b.id)))
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_series_nominations bn ON ((b.id = bn.stable_id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'dirt'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) dirt ON ((h.id = dirt.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'dirt'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* '% Breeders'' Stakes'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age = 3) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = 'filly'::public.horse_gender) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (((bn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND (bn.series_type = '3yo_filly_dirt'::public.breeders_series_types)) AND (COALESCE(dirt.starts, 0) > 0) AND ((((COALESCE(dirt.stakes_wins, 0) + COALESCE(dirt.stakes_seconds, 0)) + COALESCE(dirt.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_series_3yo_fillies_turf_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_series_3yo_fillies_turf_qualifiers AS
 SELECT DISTINCT h.id AS horse_id,
    COALESCE(turf.starts, 0) AS starts,
    COALESCE(turf.stakes_starts, 0) AS stakes_starts,
    COALESCE(turf.stakes_wins, 0) AS stakes_wins,
    COALESCE(turf.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(turf.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(turf.points, (0)::bigint) AS points
   FROM (((((public.horses h
     LEFT JOIN public.stables b ON ((h.breeder_id = b.id)))
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_series_nominations bn ON ((b.id = bn.stable_id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'turf'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) turf ON ((h.id = turf.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'turf'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* '% Breeders'' Stakes'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age = 3) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = 'filly'::public.horse_gender) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (((bn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND (bn.series_type = '3yo_filly_turf'::public.breeders_series_types)) AND (COALESCE(turf.starts, 0) > 0) AND ((((COALESCE(turf.stakes_wins, 0) + COALESCE(turf.stakes_seconds, 0)) + COALESCE(turf.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_series_3yo_turf_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_series_3yo_turf_qualifiers AS
 SELECT DISTINCT h.id AS horse_id,
    COALESCE(turf.starts, 0) AS starts,
    COALESCE(turf.stakes_starts, 0) AS stakes_starts,
    COALESCE(turf.stakes_wins, 0) AS stakes_wins,
    COALESCE(turf.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(turf.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(turf.points, (0)::bigint) AS points
   FROM (((((public.horses h
     LEFT JOIN public.stables b ON ((h.breeder_id = b.id)))
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_series_nominations bn ON ((b.id = bn.stable_id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'turf'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) turf ON ((h.id = turf.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'turf'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* '% Breeders'' Stakes'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age = 3) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['colt'::public.horse_gender, 'gelding'::public.horse_gender])) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (((bn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND (bn.series_type = '3yo_turf'::public.breeders_series_types)) AND (COALESCE(turf.starts, 0) > 0) AND ((((COALESCE(turf.stakes_wins, 0) + COALESCE(turf.stakes_seconds, 0)) + COALESCE(turf.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_series_4yo_dirt_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_series_4yo_dirt_qualifiers AS
 SELECT DISTINCT h.id AS horse_id,
    COALESCE(dirt.starts, 0) AS starts,
    COALESCE(dirt.stakes_starts, 0) AS stakes_starts,
    COALESCE(dirt.stakes_wins, 0) AS stakes_wins,
    COALESCE(dirt.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(dirt.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(dirt.points, (0)::bigint) AS points
   FROM (((((public.horses h
     LEFT JOIN public.stables b ON ((h.breeder_id = b.id)))
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_series_nominations bn ON ((b.id = bn.stable_id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'dirt'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) dirt ON ((h.id = dirt.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'dirt'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* '% Breeders'' Stakes'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age >= 4) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['colt'::public.horse_gender, 'stallion'::public.horse_gender, 'gelding'::public.horse_gender])) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (((bn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND (bn.series_type = '4yo_dirt'::public.breeders_series_types)) AND (COALESCE(dirt.starts, 0) > 0) AND ((((COALESCE(dirt.stakes_wins, 0) + COALESCE(dirt.stakes_seconds, 0)) + COALESCE(dirt.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_series_4yo_mares_dirt_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_series_4yo_mares_dirt_qualifiers AS
 SELECT DISTINCT h.id AS horse_id,
    COALESCE(dirt.starts, 0) AS starts,
    COALESCE(dirt.stakes_starts, 0) AS stakes_starts,
    COALESCE(dirt.stakes_wins, 0) AS stakes_wins,
    COALESCE(dirt.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(dirt.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(dirt.points, (0)::bigint) AS points
   FROM (((((public.horses h
     LEFT JOIN public.stables b ON ((h.breeder_id = b.id)))
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_series_nominations bn ON ((b.id = bn.stable_id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'dirt'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) dirt ON ((h.id = dirt.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'dirt'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* '% Breeders'' Stakes'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age >= 4) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['filly'::public.horse_gender, 'mare'::public.horse_gender])) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (((bn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND (bn.series_type = '4yo_mare_dirt'::public.breeders_series_types)) AND (COALESCE(dirt.starts, 0) > 0) AND ((((COALESCE(dirt.stakes_wins, 0) + COALESCE(dirt.stakes_seconds, 0)) + COALESCE(dirt.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_series_4yo_mares_turf_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_series_4yo_mares_turf_qualifiers AS
 SELECT DISTINCT h.id AS horse_id,
    COALESCE(turf.starts, 0) AS starts,
    COALESCE(turf.stakes_starts, 0) AS stakes_starts,
    COALESCE(turf.stakes_wins, 0) AS stakes_wins,
    COALESCE(turf.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(turf.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(turf.points, (0)::bigint) AS points
   FROM (((((public.horses h
     LEFT JOIN public.stables b ON ((h.breeder_id = b.id)))
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_series_nominations bn ON ((b.id = bn.stable_id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'turf'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) turf ON ((h.id = turf.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'turf'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* '% Breeders'' Stakes'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age >= 4) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['filly'::public.horse_gender, 'mare'::public.horse_gender])) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (((bn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND (bn.series_type = '4yo_mare_turf'::public.breeders_series_types)) AND (COALESCE(turf.starts, 0) > 0) AND ((((COALESCE(turf.stakes_wins, 0) + COALESCE(turf.stakes_seconds, 0)) + COALESCE(turf.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_series_4yo_turf_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_series_4yo_turf_qualifiers AS
 SELECT DISTINCT h.id AS horse_id,
    COALESCE(turf.starts, 0) AS starts,
    COALESCE(turf.stakes_starts, 0) AS stakes_starts,
    COALESCE(turf.stakes_wins, 0) AS stakes_wins,
    COALESCE(turf.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(turf.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(turf.points, (0)::bigint) AS points
   FROM (((((public.horses h
     LEFT JOIN public.stables b ON ((h.breeder_id = b.id)))
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_series_nominations bn ON ((b.id = bn.stable_id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'turf'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) turf ON ((h.id = turf.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'turf'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* '% Breeders'' Stakes'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age >= 4) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['colt'::public.horse_gender, 'stallion'::public.horse_gender, 'gelding'::public.horse_gender])) AND (ro.racehorse_type = 'flat'::public.racehorse_type) AND (((bn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND (bn.series_type = '4yo_turf'::public.breeders_series_types)) AND (COALESCE(turf.starts, 0) > 0) AND ((((COALESCE(turf.stakes_wins, 0) + COALESCE(turf.stakes_seconds, 0)) + COALESCE(turf.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_series_nominations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.breeders_series_nominations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: breeders_series_nominations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.breeders_series_nominations_id_seq OWNED BY public.breeders_series_nominations.id;


--
-- Name: breeders_series_potential_entries; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.breeders_series_potential_entries (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    stable_id bigint NOT NULL,
    record character varying NOT NULL,
    rank integer DEFAULT 0 NOT NULL,
    first_race_id bigint NOT NULL,
    second_race_id bigint NOT NULL,
    third_race_id bigint NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    series character varying
);


--
-- Name: breeders_series_potential_entries_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.breeders_series_potential_entries_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: breeders_series_potential_entries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.breeders_series_potential_entries_id_seq OWNED BY public.breeders_series_potential_entries.id;


--
-- Name: breeders_series_stable_standings; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.breeders_series_stable_standings AS
 SELECT h.breeder_id,
    s.name,
    (date_part('Year'::text, r.date))::integer AS year,
    (count(rr.id))::integer AS starts,
    (sum(
        CASE rr.finish_position
            WHEN 1 THEN 1
            ELSE 0
        END))::integer AS wins,
    (sum(
        CASE rr.finish_position
            WHEN 2 THEN 1
            ELSE 0
        END))::integer AS seconds,
    (sum(
        CASE rr.finish_position
            WHEN 3 THEN 1
            ELSE 0
        END))::integer AS thirds,
    (sum(
        CASE rr.finish_position
            WHEN 4 THEN 1
            ELSE 0
        END))::integer AS fourths,
    (sum(
        CASE rr.finish_position
            WHEN 5 THEN 1
            ELSE 0
        END))::integer AS fifths,
    sum(rr.earnings) AS earnings,
    sum(rr.points) AS points
   FROM (((public.race_result_horses rr
     LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
     LEFT JOIN public.horses h ON ((rr.horse_id = h.id)))
     LEFT JOIN public.stables s ON ((h.breeder_id = s.id)))
  WHERE ((r.race_type = 'stakes'::public.race_type) AND ((r.name)::text ~~* '% Breeders'' Stakes'::text) AND ((s.name)::text <> 'Final Furlong'::text))
  GROUP BY h.breeder_id, s.name, ((date_part('Year'::text, r.date))::integer)
  ORDER BY ((date_part('Year'::text, r.date))::integer), (sum(rr.points)) DESC, s.name;


--
-- Name: breeders_series_steeplechase_fillies_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_series_steeplechase_fillies_qualifiers AS
 SELECT DISTINCT h.id AS horse_id,
    COALESCE(jump.starts, 0) AS starts,
    COALESCE(jump.stakes_starts, 0) AS stakes_starts,
    COALESCE(jump.stakes_wins, 0) AS stakes_wins,
    COALESCE(jump.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(jump.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(jump.points, (0)::bigint) AS points
   FROM (((((public.horses h
     LEFT JOIN public.stables b ON ((h.breeder_id = b.id)))
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_series_nominations bn ON ((b.id = bn.stable_id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'steeplechase'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) jump ON ((h.id = jump.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'steeplechase'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* '% Breeders'' Stakes'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age >= 3) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['filly'::public.horse_gender, 'mare'::public.horse_gender])) AND (ro.racehorse_type = 'jump'::public.racehorse_type) AND (((bn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND (bn.series_type = 'steeplechase_filly'::public.breeders_series_types)) AND (COALESCE(jump.starts, 0) > 0) AND ((((COALESCE(jump.stakes_wins, 0) + COALESCE(jump.stakes_seconds, 0)) + COALESCE(jump.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeders_series_steeplechase_qualifiers; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.breeders_series_steeplechase_qualifiers AS
 SELECT DISTINCT h.id AS horse_id,
    COALESCE(jump.starts, 0) AS starts,
    COALESCE(jump.stakes_starts, 0) AS stakes_starts,
    COALESCE(jump.stakes_wins, 0) AS stakes_wins,
    COALESCE(jump.stakes_seconds, 0) AS stakes_seconds,
    COALESCE(jump.stakes_thirds, 0) AS stakes_thirds,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(jump.points, (0)::bigint) AS points
   FROM (((((public.horses h
     LEFT JOIN public.stables b ON ((h.breeder_id = b.id)))
     LEFT JOIN public.race_options ro ON ((h.id = ro.horse_id)))
     LEFT JOIN public.breeders_series_nominations bn ON ((b.id = bn.stable_id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE ((race_records.surface = 'steeplechase'::public.track_surface) AND ((race_records.year)::double precision = date_part('Year'::text, CURRENT_DATE)))
          GROUP BY race_records.horse_id) jump ON ((h.id = jump.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])) AND (ts.surface = 'steeplechase'::public.track_surface) AND (date_part('Year'::text, r.date) = date_part('Year'::text, CURRENT_DATE)) AND (r.date < ( SELECT (race_schedules.date - 22)
                   FROM public.race_schedules
                  WHERE ((race_schedules.name)::text ~~* '% Breeders'' Stakes'::text)
                  ORDER BY race_schedules.id
                 LIMIT 1)))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
  WHERE ((h.age >= 3) AND ((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states) AND (h.gender = ANY (ARRAY['colt'::public.horse_gender, 'stallion'::public.horse_gender, 'gelding'::public.horse_gender])) AND (ro.racehorse_type = 'jump'::public.racehorse_type) AND (((bn.year)::double precision = date_part('Year'::text, CURRENT_DATE)) AND (bn.series_type = 'steeplechase'::public.breeders_series_types)) AND (COALESCE(jump.starts, 0) > 0) AND ((((COALESCE(jump.stakes_wins, 0) + COALESCE(jump.stakes_seconds, 0)) + COALESCE(jump.stakes_thirds, 0)) + COALESCE(allowance_wins.wins, (0)::bigint)) > 0))
  WITH NO DATA;


--
-- Name: breeding_slots; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.breeding_slots (
    id bigint NOT NULL,
    month integer NOT NULL,
    start_day integer NOT NULL,
    end_day integer NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: breeding_slots_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.breeding_slots_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: breeding_slots_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.breeding_slots_id_seq OWNED BY public.breeding_slots.id;


--
-- Name: breeding_stats; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.breeding_stats (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    breeding_potential integer DEFAULT 0 NOT NULL,
    breeding_potential_grandparent integer DEFAULT 0 NOT NULL,
    dosage character varying,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: breeding_stats_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.breeding_stats_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: breeding_stats_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.breeding_stats_id_seq OWNED BY public.breeding_stats.id;


--
-- Name: breedings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.breedings (
    id bigint NOT NULL,
    mare_id bigint,
    stud_id bigint NOT NULL,
    year integer DEFAULT 0 NOT NULL,
    date date,
    due_date date,
    fee integer DEFAULT 0 NOT NULL,
    status public.breeding_statuses NOT NULL,
    legacy_id integer DEFAULT 0,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    first_foal_id bigint,
    second_foal_id bigint,
    open_booking boolean DEFAULT false NOT NULL,
    stable_id bigint NOT NULL,
    event public.birth_events,
    slot_id bigint,
    auto boolean DEFAULT false NOT NULL
);


--
-- Name: COLUMN breedings.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.breedings.status IS 'pending, approved, bred, denied';


--
-- Name: COLUMN breedings.event; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.breedings.event IS 'twins_alive, twins_death, stillborn, death, birth';


--
-- Name: breedings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.breedings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: breedings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.breedings_id_seq OWNED BY public.breedings.id;


--
-- Name: lifetime_race_records; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.lifetime_race_records AS
 SELECT horse_id,
    (sum(starts))::integer AS starts,
    (sum(stakes_starts))::integer AS stakes_starts,
    (sum(wins))::integer AS wins,
    (sum(stakes_wins))::integer AS stakes_wins,
    (sum(seconds))::integer AS seconds,
    (sum(stakes_seconds))::integer AS stakes_seconds,
    (sum(thirds))::integer AS thirds,
    (sum(stakes_thirds))::integer AS stakes_thirds,
    (sum(fourths))::integer AS fourths,
    (sum(stakes_fourths))::integer AS stakes_fourths,
    sum(points) AS points,
    (sum(earnings))::bigint AS earnings,
        CASE
            WHEN (sum(points) >= 1500) THEN 'FFCh.'::text
            WHEN (sum(points) >= 1000) THEN 'WCh.'::text
            WHEN (sum(points) >= 750) THEN 'ICh.'::text
            WHEN (sum(points) >= 500) THEN 'NCh.'::text
            WHEN (sum(points) >= 300) THEN 'GCh.'::text
            WHEN (sum(points) >= 100) THEN 'Ch.'::text
            ELSE ''::text
        END AS title_abbreviation,
    concat(
        CASE
            WHEN ((sum(starts))::integer = 0) THEN 'Unraced'::text
            ELSE
            CASE
                WHEN ((sum(stakes_wins) > 1) AND ((sum(stakes_seconds) + sum(stakes_thirds)) > 1)) THEN 'Mult. Stakes Winner, Mult. Stakes Placed'::text
                WHEN ((sum(stakes_wins) > 1) AND ((sum(stakes_seconds) + sum(stakes_thirds)) = 1)) THEN 'Mult. Stakes Winner, Stakes Placed'::text
                WHEN ((sum(stakes_wins) = 1) AND ((sum(stakes_seconds) + sum(stakes_thirds)) > 1)) THEN 'Stakes Winner, Mult. Stakes Placed'::text
                WHEN ((sum(stakes_wins) = 1) AND ((sum(stakes_seconds) + sum(stakes_thirds)) = 1)) THEN 'Stakes Winner, Stakes Placed'::text
                WHEN ((sum(stakes_wins) > 1) AND ((sum(stakes_seconds) + sum(stakes_thirds)) = 0)) THEN 'Mult. Stakes Winner'::text
                WHEN ((sum(stakes_wins) = 1) AND ((sum(stakes_seconds) + sum(stakes_thirds)) = 0)) THEN 'Stakes Winner'::text
                WHEN ((sum(stakes_wins) = 0) AND ((sum(stakes_seconds) + sum(stakes_thirds)) > 1)) THEN 'Mult. Stakes Placed'::text
                WHEN ((sum(stakes_wins) = 0) AND ((sum(stakes_seconds) + sum(stakes_thirds)) = 1)) THEN 'Stakes Placed'::text
                WHEN ((sum(wins) > 1) AND ((sum(seconds) + sum(thirds)) > 1)) THEN 'Mult. Winner, Mult. Placed'::text
                WHEN ((sum(wins) > 1) AND ((sum(seconds) + sum(thirds)) = 1)) THEN 'Mult. Winner, Placed'::text
                WHEN ((sum(wins) = 1) AND ((sum(seconds) + sum(thirds)) > 1)) THEN 'Winner, Mult. Placed'::text
                WHEN ((sum(wins) = 1) AND ((sum(seconds) + sum(thirds)) = 1)) THEN 'Winner, Placed'::text
                WHEN ((sum(wins) > 1) AND ((sum(seconds) + sum(thirds)) = 0)) THEN 'Mult. Winner'::text
                WHEN ((sum(wins) = 1) AND ((sum(seconds) + sum(thirds)) = 0)) THEN 'Winner'::text
                WHEN ((sum(wins) = 0) AND ((sum(seconds) + sum(thirds)) > 1)) THEN 'Mult. Placed'::text
                WHEN ((sum(wins) = 0) AND ((sum(seconds) + sum(thirds)) = 1)) THEN 'Placed'::text
                ELSE 'Unplaced'::text
            END
        END,
        CASE
            WHEN (sum(earnings) > (2000000)::numeric) THEN ', Multi-Millionaire'::text
            WHEN (sum(earnings) >= (1000000)::numeric) THEN ', Millionaire'::text
            ELSE ''::text
        END) AS description,
    concat(
        CASE
            WHEN (EXISTS ( SELECT 1
               FROM (public.race_result_horses rr
                 JOIN public.race_results r ON ((rr.race_id = r.id)))
              WHERE ((rr.horse_id = race_records.horse_id) AND (rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 1'::public.race_grade)))) THEN 'G1'::text
            ELSE
            CASE
                WHEN (EXISTS ( SELECT 1
                   FROM (public.race_result_horses rr
                     JOIN public.race_results r ON ((rr.race_id = r.id)))
                  WHERE ((rr.horse_id = race_records.horse_id) AND (rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 2'::public.race_grade)))) THEN 'G2'::text
                ELSE
                CASE
                    WHEN (EXISTS ( SELECT 1
                       FROM (public.race_result_horses rr
                         JOIN public.race_results r ON ((rr.race_id = r.id)))
                      WHERE ((rr.horse_id = race_records.horse_id) AND (rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 3'::public.race_grade)))) THEN 'G3'::text
                    ELSE
                    CASE
                        WHEN (EXISTS ( SELECT 1
                           FROM (public.race_result_horses rr
                             JOIN public.race_results r ON ((rr.race_id = r.id)))
                          WHERE ((rr.horse_id = race_records.horse_id) AND (rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Ungraded'::public.race_grade)))) THEN 'U'::text
                        ELSE
                        CASE
                            WHEN (EXISTS ( SELECT 1
                               FROM (public.race_result_horses rr
                                 JOIN public.race_results r ON ((rr.race_id = r.id)))
                              WHERE ((rr.horse_id = race_records.horse_id) AND (rr.finish_position = 1) AND ((r.race_type)::text ~~* '%allowance'::text)))) THEN 'A'::text
                            ELSE
                            CASE
                                WHEN (EXISTS ( SELECT 1
                                   FROM (public.race_result_horses rr
                                     JOIN public.race_results r ON ((rr.race_id = r.id)))
                                  WHERE ((rr.horse_id = race_records.horse_id) AND (rr.finish_position = 1) AND (r.race_type = 'claiming'::public.race_type)))) THEN 'C'::text
                                ELSE
                                CASE
                                    WHEN ((sum(wins))::integer > 0) THEN 'M'::text
                                    ELSE ''::text
                                END
                            END
                        END
                    END
                END
            END
        END) AS top_win_abbr,
        CASE
            WHEN (sum(earnings) > (1000000)::numeric) THEN concat((round((sum(earnings) / (1000000)::numeric), 1))::text, 'M')
            ELSE concat((round((sum(earnings) / (1000)::numeric), 1))::text, 'K')
        END AS money_abbreviation
   FROM public.race_records
  GROUP BY horse_id
  WITH NO DATA;


--
-- Name: broodmare_foal_records; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.broodmare_foal_records AS
 SELECT h.id AS horse_id,
    (COALESCE(sum(foals.born), (0)::bigint))::integer AS born_foals_count,
    (COALESCE(sum(foals.unborn), (0)::bigint))::integer AS unborn_foals_count,
        CASE
            WHEN (COALESCE(sum(foals.born), (0)::bigint) > 0) THEN (COALESCE(sum(foals.stillborn), (0)::bigint))::integer
            ELSE 0
        END AS stillborn_foals_count,
        CASE
            WHEN (COALESCE(sum(foals.born), (0)::bigint) > 0) THEN (COALESCE(sum(foals.raced), (0)::bigint))::integer
            ELSE 0
        END AS raced_foals_count,
        CASE
            WHEN (COALESCE(sum(foals.born), (0)::bigint) > 0) THEN (COALESCE(sum(foals.winners), (0)::bigint))::integer
            ELSE 0
        END AS winning_foals_count,
        CASE
            WHEN (COALESCE(sum(foals.winners), (0)::bigint) > 0) THEN (COALESCE(sum(foals.stakes_winners), (0)::bigint))::integer
            ELSE 0
        END AS stakes_winning_foals_count,
        CASE
            WHEN (COALESCE(sum(foals.winners), (0)::bigint) > 0) THEN (COALESCE(sum(foals.multi_stakes_winners), (0)::bigint))::integer
            ELSE 0
        END AS multi_stakes_winning_foals_count,
        CASE
            WHEN (COALESCE(sum(foals.raced), (0)::bigint) > 0) THEN (COALESCE(sum(foals.millionaires), (0)::bigint))::integer
            ELSE 0
        END AS millionaire_foals_count,
        CASE
            WHEN (COALESCE(sum(foals.raced), (0)::bigint) > 0) THEN (COALESCE(sum(foals.multi_millionaires), (0)::bigint))::integer
            ELSE 0
        END AS multi_millionaire_foals_count,
    (COALESCE(sum(foals.races), (0)::bigint))::integer AS total_foal_races,
    (COALESCE(sum(foals.earnings), (0)::numeric))::bigint AS total_foal_earnings,
    (COALESCE(sum(foals.points), (0)::numeric))::integer AS total_foal_points,
    floor((sum(foals.earnings) / (sum(foals.raced))::numeric)) AS average_earnings,
        CASE
            WHEN (((sum(foals.points) / (sum(foals.races))::numeric) >= 10.1) AND (sum(foals.races) >= 50)) THEN 'platinum'::text
            WHEN (((sum(foals.points) / (sum(foals.races))::numeric) >= 6.1) AND (sum(foals.races) >= 30)) THEN 'gold'::text
            WHEN ((sum(foals.points) / (sum(foals.races))::numeric) >= 3.1) THEN 'silver'::text
            WHEN ((sum(foals.points) / (sum(foals.races))::numeric) >= 0.1) THEN 'bronze'::text
            ELSE NULL::text
        END AS breed_ranking,
    round((sum(foals.points) / (sum(foals.races))::numeric), 1) AS breed_ranking_points,
    min(b.due_date) AS next_due_date,
    min(b.stud_id) AS in_foal_stud_id
   FROM ((public.horses h
     LEFT JOIN ( SELECT
                CASE
                    WHEN (h2.date_of_birth > CURRENT_DATE) THEN 1
                    ELSE 0
                END AS unborn,
                CASE
                    WHEN (h2.date_of_birth <= CURRENT_DATE) THEN 1
                    ELSE 0
                END AS born,
                CASE
                    WHEN ((h2.date_of_birth <= CURRENT_DATE) AND (h2.date_of_birth = h2.date_of_death)) THEN 1
                    ELSE 0
                END AS stillborn,
                CASE
                    WHEN (lrr.starts > 0) THEN 1
                    ELSE 0
                END AS raced,
                CASE
                    WHEN (lrr.wins > 0) THEN 1
                    ELSE 0
                END AS winners,
                CASE
                    WHEN (lrr.stakes_wins >= 1) THEN 1
                    ELSE 0
                END AS stakes_winners,
                CASE
                    WHEN (lrr.stakes_wins > 1) THEN 1
                    ELSE 0
                END AS multi_stakes_winners,
                CASE
                    WHEN (lrr.earnings >= 1000000) THEN 1
                    ELSE 0
                END AS millionaires,
                CASE
                    WHEN (lrr.earnings >= 2000000) THEN 1
                    ELSE 0
                END AS multi_millionaires,
            lrr.starts AS races,
            lrr.earnings,
            lrr.points,
            h2.dam_id
           FROM (public.horses h2
             LEFT JOIN public.lifetime_race_records lrr ON ((h2.id = lrr.horse_id)))) foals ON ((h.id = foals.dam_id)))
     LEFT JOIN public.breedings b ON (((b.mare_id = h.id) AND (b.status = 'bred'::public.breeding_statuses))))
  WHERE (((h.type)::text = 'Horses::Horse::Broodmare'::text) AND (h.gender = ANY (ARRAY['filly'::public.horse_gender, 'mare'::public.horse_gender])) AND ((h.date_of_death IS NULL) OR (h.date_of_birth <> h.date_of_death)) AND ((b.id IS NULL) OR (b.status = 'bred'::public.breeding_statuses)))
  GROUP BY h.id
 HAVING (((COALESCE(sum(foals.born), (0)::bigint) + COALESCE(sum(foals.unborn), (0)::bigint)) > 0) OR (count(b.id) > 0))
  WITH NO DATA;


--
-- Name: broodmare_shipments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.broodmare_shipments (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    departure_date date NOT NULL,
    arrival_date date NOT NULL,
    mode public.shipping_mode NOT NULL,
    starting_farm_id bigint NOT NULL,
    ending_farm_id bigint NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    scheduled boolean DEFAULT false NOT NULL
);


--
-- Name: COLUMN broodmare_shipments.mode; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.broodmare_shipments.mode IS 'road, air';


--
-- Name: broodmare_shipments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.broodmare_shipments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: broodmare_shipments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.broodmare_shipments_id_seq OWNED BY public.broodmare_shipments.id;


--
-- Name: budget_transactions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.budget_transactions (
    id bigint NOT NULL,
    activity_type public.budget_activity_type,
    amount integer DEFAULT 0 NOT NULL,
    balance integer DEFAULT 0 NOT NULL,
    description text NOT NULL,
    legacy_budget_id integer DEFAULT 0,
    legacy_stable_id integer DEFAULT 0,
    stable_id bigint NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: COLUMN budget_transactions.activity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.budget_transactions.activity_type IS 'sold_horse, bought_horse, bred_mare, bred_stud, claimed_horse, entered_race, shipped_horse, race_winnings, jockey_fee, nominated_racehorse, nominated_stallion, boarded_horse';


--
-- Name: budget_transactions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.budget_transactions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: budget_transactions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.budget_transactions_id_seq OWNED BY public.budget_transactions.id;


--
-- Name: claims; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.claims (
    id bigint NOT NULL,
    entry_id bigint NOT NULL,
    claimer_id bigint NOT NULL,
    owner_id bigint NOT NULL,
    race_date date NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: claims_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.claims_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: claims_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.claims_id_seq OWNED BY public.claims.id;


--
-- Name: condition_race_records; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.condition_race_records AS
 SELECT h.id AS horse_id,
    COALESCE(fast_starts.starts, (0)::bigint) AS fast_starts,
    COALESCE(fast_stakes_starts.starts, (0)::bigint) AS fast_stakes_starts,
    COALESCE(fast_wins.wins, (0)::bigint) AS fast_wins,
    COALESCE(fast_stakes_wins.wins, (0)::bigint) AS fast_stakes_wins,
    COALESCE(fast_seconds.seconds, (0)::bigint) AS fast_seconds,
    COALESCE(fast_stakes_seconds.seconds, (0)::bigint) AS fast_stakes_seconds,
    COALESCE(fast_thirds.thirds, (0)::bigint) AS fast_thirds,
    COALESCE(fast_stakes_thirds.thirds, (0)::bigint) AS fast_stakes_thirds,
    COALESCE(fast_fourths.fourths, (0)::bigint) AS fast_fourths,
    COALESCE(fast_stakes_fourths.fourths, (0)::bigint) AS fast_stakes_fourths,
    COALESCE(good_starts.starts, (0)::bigint) AS good_starts,
    COALESCE(good_stakes_starts.starts, (0)::bigint) AS good_stakes_starts,
    COALESCE(good_wins.wins, (0)::bigint) AS good_wins,
    COALESCE(good_stakes_wins.wins, (0)::bigint) AS good_stakes_wins,
    COALESCE(good_seconds.seconds, (0)::bigint) AS good_seconds,
    COALESCE(good_stakes_seconds.seconds, (0)::bigint) AS good_stakes_seconds,
    COALESCE(good_thirds.thirds, (0)::bigint) AS good_thirds,
    COALESCE(good_stakes_thirds.thirds, (0)::bigint) AS good_stakes_thirds,
    COALESCE(good_fourths.fourths, (0)::bigint) AS good_fourths,
    COALESCE(good_stakes_fourths.fourths, (0)::bigint) AS good_stakes_fourths,
    COALESCE(wet_starts.starts, (0)::bigint) AS wet_starts,
    COALESCE(wet_stakes_starts.starts, (0)::bigint) AS wet_stakes_starts,
    COALESCE(wet_wins.wins, (0)::bigint) AS wet_wins,
    COALESCE(wet_stakes_wins.wins, (0)::bigint) AS wet_stakes_wins,
    COALESCE(wet_seconds.seconds, (0)::bigint) AS wet_seconds,
    COALESCE(wet_stakes_seconds.seconds, (0)::bigint) AS wet_stakes_seconds,
    COALESCE(wet_thirds.thirds, (0)::bigint) AS wet_thirds,
    COALESCE(wet_stakes_thirds.thirds, (0)::bigint) AS wet_stakes_thirds,
    COALESCE(wet_fourths.fourths, (0)::bigint) AS wet_fourths,
    COALESCE(wet_stakes_fourths.fourths, (0)::bigint) AS wet_stakes_fourths,
    COALESCE(slow_starts.starts, (0)::bigint) AS slow_starts,
    COALESCE(slow_stakes_starts.starts, (0)::bigint) AS slow_stakes_starts,
    COALESCE(slow_wins.wins, (0)::bigint) AS slow_wins,
    COALESCE(slow_stakes_wins.wins, (0)::bigint) AS slow_stakes_wins,
    COALESCE(slow_seconds.seconds, (0)::bigint) AS slow_seconds,
    COALESCE(slow_stakes_seconds.seconds, (0)::bigint) AS slow_stakes_seconds,
    COALESCE(slow_thirds.thirds, (0)::bigint) AS slow_thirds,
    COALESCE(slow_stakes_thirds.thirds, (0)::bigint) AS slow_stakes_thirds,
    COALESCE(slow_fourths.fourths, (0)::bigint) AS slow_fourths,
    COALESCE(slow_stakes_fourths.fourths, (0)::bigint) AS slow_stakes_fourths
   FROM ((((((((((((((((((((((((((((((((((((((((public.horses h
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE (r.condition = 'fast'::public.track_condition)
          GROUP BY rr.horse_id) fast_starts ON ((h.id = fast_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (r.condition = 'fast'::public.track_condition))
          GROUP BY rr.horse_id) fast_stakes_starts ON ((h.id = fast_stakes_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 1) AND (r.condition = 'fast'::public.track_condition))
          GROUP BY rr.horse_id) fast_wins ON ((h.id = fast_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (r.condition = 'fast'::public.track_condition))
          GROUP BY rr.horse_id) fast_stakes_wins ON ((h.id = fast_stakes_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 2) AND (r.condition = 'fast'::public.track_condition))
          GROUP BY rr.horse_id) fast_seconds ON ((h.id = fast_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (r.condition = 'fast'::public.track_condition))
          GROUP BY rr.horse_id) fast_stakes_seconds ON ((h.id = fast_stakes_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 3) AND (r.condition = 'fast'::public.track_condition))
          GROUP BY rr.horse_id) fast_thirds ON ((h.id = fast_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (r.condition = 'fast'::public.track_condition))
          GROUP BY rr.horse_id) fast_stakes_thirds ON ((h.id = fast_stakes_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 4) AND (r.condition = 'fast'::public.track_condition))
          GROUP BY rr.horse_id) fast_fourths ON ((h.id = fast_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 4) AND (r.race_type = 'stakes'::public.race_type) AND (r.condition = 'fast'::public.track_condition))
          GROUP BY rr.horse_id) fast_stakes_fourths ON ((h.id = fast_stakes_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE (r.condition = 'good'::public.track_condition)
          GROUP BY rr.horse_id) good_starts ON ((h.id = good_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (r.condition = 'good'::public.track_condition))
          GROUP BY rr.horse_id) good_stakes_starts ON ((h.id = good_stakes_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 1) AND (r.condition = 'good'::public.track_condition))
          GROUP BY rr.horse_id) good_wins ON ((h.id = good_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (r.condition = 'good'::public.track_condition))
          GROUP BY rr.horse_id) good_stakes_wins ON ((h.id = good_stakes_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 2) AND (r.condition = 'good'::public.track_condition))
          GROUP BY rr.horse_id) good_seconds ON ((h.id = good_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (r.condition = 'good'::public.track_condition))
          GROUP BY rr.horse_id) good_stakes_seconds ON ((h.id = good_stakes_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 3) AND (r.condition = 'good'::public.track_condition))
          GROUP BY rr.horse_id) good_thirds ON ((h.id = good_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (r.condition = 'good'::public.track_condition))
          GROUP BY rr.horse_id) good_stakes_thirds ON ((h.id = good_stakes_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 4) AND (r.condition = 'good'::public.track_condition))
          GROUP BY rr.horse_id) good_fourths ON ((h.id = good_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 4) AND (r.race_type = 'stakes'::public.race_type) AND (r.condition = 'good'::public.track_condition))
          GROUP BY rr.horse_id) good_stakes_fourths ON ((h.id = good_stakes_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE (r.condition = 'wet'::public.track_condition)
          GROUP BY rr.horse_id) wet_starts ON ((h.id = wet_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (r.condition = 'wet'::public.track_condition))
          GROUP BY rr.horse_id) wet_stakes_starts ON ((h.id = wet_stakes_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 1) AND (r.condition = 'wet'::public.track_condition))
          GROUP BY rr.horse_id) wet_wins ON ((h.id = wet_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (r.condition = 'wet'::public.track_condition))
          GROUP BY rr.horse_id) wet_stakes_wins ON ((h.id = wet_stakes_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 2) AND (r.condition = 'wet'::public.track_condition))
          GROUP BY rr.horse_id) wet_seconds ON ((h.id = wet_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (r.condition = 'wet'::public.track_condition))
          GROUP BY rr.horse_id) wet_stakes_seconds ON ((h.id = wet_stakes_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 3) AND (r.condition = 'wet'::public.track_condition))
          GROUP BY rr.horse_id) wet_thirds ON ((h.id = wet_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (r.condition = 'wet'::public.track_condition))
          GROUP BY rr.horse_id) wet_stakes_thirds ON ((h.id = wet_stakes_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 4) AND (r.condition = 'wet'::public.track_condition))
          GROUP BY rr.horse_id) wet_fourths ON ((h.id = wet_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 4) AND (r.race_type = 'stakes'::public.race_type) AND (r.condition = 'wet'::public.track_condition))
          GROUP BY rr.horse_id) wet_stakes_fourths ON ((h.id = wet_stakes_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE (r.condition = 'slow'::public.track_condition)
          GROUP BY rr.horse_id) slow_starts ON ((h.id = slow_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (r.condition = 'slow'::public.track_condition))
          GROUP BY rr.horse_id) slow_stakes_starts ON ((h.id = slow_stakes_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 1) AND (r.condition = 'slow'::public.track_condition))
          GROUP BY rr.horse_id) slow_wins ON ((h.id = slow_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (r.condition = 'slow'::public.track_condition))
          GROUP BY rr.horse_id) slow_stakes_wins ON ((h.id = slow_stakes_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 2) AND (r.condition = 'slow'::public.track_condition))
          GROUP BY rr.horse_id) slow_seconds ON ((h.id = slow_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (r.condition = 'slow'::public.track_condition))
          GROUP BY rr.horse_id) slow_stakes_seconds ON ((h.id = slow_stakes_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 3) AND (r.condition = 'slow'::public.track_condition))
          GROUP BY rr.horse_id) slow_thirds ON ((h.id = slow_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (r.condition = 'slow'::public.track_condition))
          GROUP BY rr.horse_id) slow_stakes_thirds ON ((h.id = slow_stakes_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 4) AND (r.condition = 'slow'::public.track_condition))
          GROUP BY rr.horse_id) slow_fourths ON ((h.id = slow_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 4) AND (r.race_type = 'stakes'::public.race_type) AND (r.condition = 'slow'::public.track_condition))
          GROUP BY rr.horse_id) slow_stakes_fourths ON ((h.id = slow_stakes_fourths.horse_id)));


--
-- Name: distance_race_records; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.distance_race_records AS
 SELECT h.id AS horse_id,
    COALESCE(sprint_starts.starts, (0)::bigint) AS sprint_starts,
    COALESCE(sprint_stakes_starts.starts, (0)::bigint) AS sprint_stakes_starts,
    COALESCE(sprint_wins.wins, (0)::bigint) AS sprint_wins,
    COALESCE(sprint_stakes_wins.wins, (0)::bigint) AS sprint_stakes_wins,
    COALESCE(sprint_seconds.seconds, (0)::bigint) AS sprint_seconds,
    COALESCE(sprint_stakes_seconds.seconds, (0)::bigint) AS sprint_stakes_seconds,
    COALESCE(sprint_thirds.thirds, (0)::bigint) AS sprint_thirds,
    COALESCE(sprint_stakes_thirds.thirds, (0)::bigint) AS sprint_stakes_thirds,
    COALESCE(sprint_fourths.fourths, (0)::bigint) AS sprint_fourths,
    COALESCE(sprint_stakes_fourths.fourths, (0)::bigint) AS sprint_stakes_fourths,
    COALESCE(mid_starts.starts, (0)::bigint) AS mid_starts,
    COALESCE(mid_stakes_starts.starts, (0)::bigint) AS mid_stakes_starts,
    COALESCE(mid_wins.wins, (0)::bigint) AS mid_wins,
    COALESCE(mid_stakes_wins.wins, (0)::bigint) AS mid_stakes_wins,
    COALESCE(mid_seconds.seconds, (0)::bigint) AS mid_seconds,
    COALESCE(mid_stakes_seconds.seconds, (0)::bigint) AS mid_stakes_seconds,
    COALESCE(mid_thirds.thirds, (0)::bigint) AS mid_thirds,
    COALESCE(mid_stakes_thirds.thirds, (0)::bigint) AS mid_stakes_thirds,
    COALESCE(mid_fourths.fourths, (0)::bigint) AS mid_fourths,
    COALESCE(mid_stakes_fourths.fourths, (0)::bigint) AS mid_stakes_fourths,
    COALESCE(long_starts.starts, (0)::bigint) AS long_starts,
    COALESCE(long_stakes_starts.starts, (0)::bigint) AS long_stakes_starts,
    COALESCE(long_wins.wins, (0)::bigint) AS long_wins,
    COALESCE(long_stakes_wins.wins, (0)::bigint) AS long_stakes_wins,
    COALESCE(long_seconds.seconds, (0)::bigint) AS long_seconds,
    COALESCE(long_stakes_seconds.seconds, (0)::bigint) AS long_stakes_seconds,
    COALESCE(long_thirds.thirds, (0)::bigint) AS long_thirds,
    COALESCE(long_stakes_thirds.thirds, (0)::bigint) AS long_stakes_thirds,
    COALESCE(long_fourths.fourths, (0)::bigint) AS long_fourths,
    COALESCE(long_stakes_fourths.fourths, (0)::bigint) AS long_stakes_fourths,
    COALESCE(jump_sprint_starts.starts, (0)::bigint) AS jump_sprint_starts,
    COALESCE(jump_sprint_stakes_starts.starts, (0)::bigint) AS jump_sprint_stakes_starts,
    COALESCE(jump_sprint_wins.wins, (0)::bigint) AS jump_sprint_wins,
    COALESCE(jump_sprint_stakes_wins.wins, (0)::bigint) AS jump_sprint_stakes_wins,
    COALESCE(jump_sprint_seconds.seconds, (0)::bigint) AS jump_sprint_seconds,
    COALESCE(jump_sprint_stakes_seconds.seconds, (0)::bigint) AS jump_sprint_stakes_seconds,
    COALESCE(jump_sprint_thirds.thirds, (0)::bigint) AS jump_sprint_thirds,
    COALESCE(jump_sprint_stakes_thirds.thirds, (0)::bigint) AS jump_sprint_stakes_thirds,
    COALESCE(jump_sprint_fourths.fourths, (0)::bigint) AS jump_sprint_fourths,
    COALESCE(jump_sprint_stakes_fourths.fourths, (0)::bigint) AS jump_sprint_stakes_fourths,
    COALESCE(jump_mid_starts.starts, (0)::bigint) AS jump_mid_starts,
    COALESCE(jump_mid_stakes_starts.starts, (0)::bigint) AS jump_mid_stakes_starts,
    COALESCE(jump_mid_wins.wins, (0)::bigint) AS jump_mid_wins,
    COALESCE(jump_mid_stakes_wins.wins, (0)::bigint) AS jump_mid_stakes_wins,
    COALESCE(jump_mid_seconds.seconds, (0)::bigint) AS jump_mid_seconds,
    COALESCE(jump_mid_stakes_seconds.seconds, (0)::bigint) AS jump_mid_stakes_seconds,
    COALESCE(jump_mid_thirds.thirds, (0)::bigint) AS jump_mid_thirds,
    COALESCE(jump_mid_stakes_thirds.thirds, (0)::bigint) AS jump_mid_stakes_thirds,
    COALESCE(jump_mid_fourths.fourths, (0)::bigint) AS jump_mid_fourths,
    COALESCE(jump_mid_stakes_fourths.fourths, (0)::bigint) AS jump_mid_stakes_fourths,
    COALESCE(jump_long_starts.starts, (0)::bigint) AS jump_long_starts,
    COALESCE(jump_long_stakes_starts.starts, (0)::bigint) AS jump_long_stakes_starts,
    COALESCE(jump_long_wins.wins, (0)::bigint) AS jump_long_wins,
    COALESCE(jump_long_stakes_wins.wins, (0)::bigint) AS jump_long_stakes_wins,
    COALESCE(jump_long_seconds.seconds, (0)::bigint) AS jump_long_seconds,
    COALESCE(jump_long_stakes_seconds.seconds, (0)::bigint) AS jump_long_stakes_seconds,
    COALESCE(jump_long_thirds.thirds, (0)::bigint) AS jump_long_thirds,
    COALESCE(jump_long_stakes_thirds.thirds, (0)::bigint) AS jump_long_stakes_thirds,
    COALESCE(jump_long_fourths.fourths, (0)::bigint) AS jump_long_fourths,
    COALESCE(jump_long_stakes_fourths.fourths, (0)::bigint) AS jump_long_stakes_fourths
   FROM ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((public.horses h
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.distance <= 7.5) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) sprint_starts ON ((h.id = sprint_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.distance <= 7.5) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) sprint_stakes_starts ON ((h.id = sprint_stakes_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.distance <= 7.5) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) sprint_wins ON ((h.id = sprint_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.distance <= 7.5) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) sprint_stakes_wins ON ((h.id = sprint_stakes_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.distance <= 7.5) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) sprint_seconds ON ((h.id = sprint_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.distance <= 7.5) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) sprint_stakes_seconds ON ((h.id = sprint_stakes_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.distance <= 7.5) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) sprint_thirds ON ((h.id = sprint_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.distance <= 7.5) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) sprint_stakes_thirds ON ((h.id = sprint_stakes_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 4) AND (r.distance <= 7.5) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) sprint_fourths ON ((h.id = sprint_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 4) AND (r.distance <= 7.5) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) sprint_stakes_fourths ON ((h.id = sprint_stakes_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.distance >= 8.0) AND (r.distance <= 10.0) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) mid_starts ON ((h.id = mid_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.distance >= 8.0) AND (r.distance <= 10.0) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) mid_stakes_starts ON ((h.id = mid_stakes_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND ((r.distance >= 8.0) AND (r.distance <= 10.0)) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) mid_wins ON ((h.id = mid_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND ((r.distance >= 8.0) AND (r.distance <= 10.0)) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) mid_stakes_wins ON ((h.id = mid_stakes_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND ((r.distance >= 8.0) AND (r.distance <= 10.0)) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) mid_seconds ON ((h.id = mid_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND ((r.distance >= 8.0) AND (r.distance <= 10.0)) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) mid_stakes_seconds ON ((h.id = mid_stakes_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND ((r.distance >= 8.0) AND (r.distance <= 10.0)) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) mid_thirds ON ((h.id = mid_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND ((r.distance >= 8.0) AND (r.distance <= 10.0)) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) mid_stakes_thirds ON ((h.id = mid_stakes_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 4) AND ((r.distance >= 8.0) AND (r.distance <= 10.0)) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) mid_fourths ON ((h.id = mid_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 4) AND ((r.distance >= 8.0) AND (r.distance <= 10.0)) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) mid_stakes_fourths ON ((h.id = mid_stakes_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.distance > 10.0) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) long_starts ON ((h.id = long_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.distance > 10.0) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) long_stakes_starts ON ((h.id = long_stakes_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.distance > 10.0) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) long_wins ON ((h.id = long_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.distance > 10.0) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) long_stakes_wins ON ((h.id = long_stakes_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.distance > 10.0) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) long_seconds ON ((h.id = long_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.distance > 10.0) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) long_stakes_seconds ON ((h.id = long_stakes_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.distance > 10.0) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) long_thirds ON ((h.id = long_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.distance > 10.0) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) long_stakes_thirds ON ((h.id = long_stakes_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 4) AND (r.distance > 10.0) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) long_fourths ON ((h.id = long_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 4) AND (r.distance > 10.0) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface <> 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) long_stakes_fourths ON ((h.id = long_stakes_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.distance <= (12)::numeric) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_sprint_starts ON ((h.id = jump_sprint_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.distance <= (12)::numeric) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_sprint_stakes_starts ON ((h.id = jump_sprint_stakes_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.distance <= (12)::numeric) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_sprint_wins ON ((h.id = jump_sprint_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.distance <= (12)::numeric) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_sprint_stakes_wins ON ((h.id = jump_sprint_stakes_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.distance <= (12)::numeric) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_sprint_seconds ON ((h.id = jump_sprint_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.distance <= (12)::numeric) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_sprint_stakes_seconds ON ((h.id = jump_sprint_stakes_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.distance <= (12)::numeric) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_sprint_thirds ON ((h.id = jump_sprint_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.distance <= (12)::numeric) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_sprint_stakes_thirds ON ((h.id = jump_sprint_stakes_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 4) AND (r.distance <= (12)::numeric) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_sprint_fourths ON ((h.id = jump_sprint_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 4) AND (r.distance <= (12)::numeric) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_sprint_stakes_fourths ON ((h.id = jump_sprint_stakes_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.distance >= 12.5) AND (r.distance <= 18.0) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_mid_starts ON ((h.id = jump_mid_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.distance >= 12.5) AND (r.distance <= 18.0) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_mid_stakes_starts ON ((h.id = jump_mid_stakes_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND ((r.distance >= 12.5) AND (r.distance <= 18.0)) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_mid_wins ON ((h.id = jump_mid_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND ((r.distance >= 12.5) AND (r.distance <= 18.0)) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_mid_stakes_wins ON ((h.id = jump_mid_stakes_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND ((r.distance >= 12.5) AND (r.distance <= 18.0)) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_mid_seconds ON ((h.id = jump_mid_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND ((r.distance >= 12.5) AND (r.distance <= 18.0)) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_mid_stakes_seconds ON ((h.id = jump_mid_stakes_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND ((r.distance >= 12.5) AND (r.distance <= 18.0)) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_mid_thirds ON ((h.id = jump_mid_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND ((r.distance >= 12.5) AND (r.distance <= 18.0)) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_mid_stakes_thirds ON ((h.id = jump_mid_stakes_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 4) AND ((r.distance >= 12.5) AND (r.distance <= 18.0)) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_mid_fourths ON ((h.id = jump_mid_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 4) AND ((r.distance >= 12.5) AND (r.distance <= 18.0)) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_mid_stakes_fourths ON ((h.id = jump_mid_stakes_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.distance > 18.0) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_long_starts ON ((h.id = jump_long_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((r.distance > 18.0) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_long_stakes_starts ON ((h.id = jump_long_stakes_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.distance > 18.0) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_long_wins ON ((h.id = jump_long_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 1) AND (r.distance > 18.0) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_long_stakes_wins ON ((h.id = jump_long_stakes_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.distance > 18.0) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_long_seconds ON ((h.id = jump_long_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 2) AND (r.distance > 18.0) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_long_stakes_seconds ON ((h.id = jump_long_stakes_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.distance > 18.0) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_long_thirds ON ((h.id = jump_long_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 3) AND (r.distance > 18.0) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_long_stakes_thirds ON ((h.id = jump_long_stakes_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 4) AND (r.distance > 18.0) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_long_fourths ON ((h.id = jump_long_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM ((public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
             LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
          WHERE ((rr.finish_position = 4) AND (r.distance > 18.0) AND (r.race_type = 'stakes'::public.race_type) AND (ts.surface = 'steeplechase'::public.track_surface))
          GROUP BY rr.horse_id) jump_long_stakes_fourths ON ((h.id = jump_long_stakes_fourths.horse_id)));


--
-- Name: eclipse_award_contenders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.eclipse_award_contenders (
    id bigint NOT NULL,
    awardable_type character varying NOT NULL,
    awardable_id bigint NOT NULL,
    year integer DEFAULT 0 NOT NULL,
    category public.eclipse_award_categories NOT NULL,
    voting_starts_at timestamp(6) with time zone NOT NULL,
    voting_ends_at timestamp(6) with time zone NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    record character varying DEFAULT 'None'::character varying NOT NULL,
    tie_breaker boolean DEFAULT false NOT NULL
);


--
-- Name: COLUMN eclipse_award_contenders.category; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eclipse_award_contenders.category IS '2yo_colt,2yo_filly,3yo_colt,3yo_filly,older_horse,older_mare,sprinter,classic,endurance,turf_horse,turf_mare,sc_colt,sc_filly,sc_horse,sc_mare,horse,stable,breeder,sire';


--
-- Name: eclipse_award_contenders_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.eclipse_award_contenders_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: eclipse_award_contenders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.eclipse_award_contenders_id_seq OWNED BY public.eclipse_award_contenders.id;


--
-- Name: eclipse_award_votes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.eclipse_award_votes (
    id bigint NOT NULL,
    contender_id bigint NOT NULL,
    voter_id bigint NOT NULL,
    category public.eclipse_award_categories NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    year integer DEFAULT 0 NOT NULL
);


--
-- Name: eclipse_award_votes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.eclipse_award_votes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: eclipse_award_votes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.eclipse_award_votes_id_seq OWNED BY public.eclipse_award_votes.id;


--
-- Name: eclipse_awards; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.eclipse_awards (
    id bigint NOT NULL,
    awardable_type character varying NOT NULL,
    awardable_id bigint NOT NULL,
    year integer DEFAULT 0 NOT NULL,
    category public.eclipse_award_categories NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: COLUMN eclipse_awards.category; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eclipse_awards.category IS '2yo_colt,2yo_filly,3yo_colt,3yo_filly,older_horse,older_mare,sprinter,classic,endurance,turf_horse,turf_mare,sc_colt,sc_filly,sc_horse,sc_mare,horse,stable,breeder,sire';


--
-- Name: eclipse_awards_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.eclipse_awards_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: eclipse_awards_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.eclipse_awards_id_seq OWNED BY public.eclipse_awards.id;


--
-- Name: equipment_race_records; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.equipment_race_records AS
 SELECT rr.horse_id,
    rr.equipment,
    count(rr.id) AS starts,
    sum(
        CASE
            WHEN (r.race_type = 'stakes'::public.race_type) THEN 1
            ELSE 0
        END) AS stakes_starts,
    sum(
        CASE rr.finish_position
            WHEN 1 THEN 1
            ELSE 0
        END) AS wins,
    sum(
        CASE
            WHEN ((r.race_type = 'stakes'::public.race_type) AND (rr.finish_position = 1)) THEN 1
            ELSE 0
        END) AS stakes_wins,
    sum(
        CASE rr.finish_position
            WHEN 2 THEN 1
            ELSE 0
        END) AS seconds,
    sum(
        CASE
            WHEN ((r.race_type = 'stakes'::public.race_type) AND (rr.finish_position = 2)) THEN 1
            ELSE 0
        END) AS stakes_seconds,
    sum(
        CASE rr.finish_position
            WHEN 3 THEN 1
            ELSE 0
        END) AS thirds,
    sum(
        CASE
            WHEN ((r.race_type = 'stakes'::public.race_type) AND (rr.finish_position = 3)) THEN 1
            ELSE 0
        END) AS stakes_thirds,
    sum(
        CASE rr.finish_position
            WHEN 4 THEN 1
            ELSE 0
        END) AS fourths,
    sum(
        CASE
            WHEN ((r.race_type = 'stakes'::public.race_type) AND (rr.finish_position = 4)) THEN 1
            ELSE 0
        END) AS stakes_fourths
   FROM (public.race_result_horses rr
     LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
  GROUP BY rr.horse_id, rr.equipment;


--
-- Name: famous_stud_nominations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.famous_stud_nominations (
    id bigint NOT NULL,
    submitter_id bigint NOT NULL,
    name character varying NOT NULL,
    sire_id bigint,
    sire_name character varying,
    dam_id bigint,
    dam_name character varying,
    ran_on_dirt boolean DEFAULT false NOT NULL,
    ran_on_turf boolean DEFAULT false NOT NULL,
    ran_on_jumps boolean DEFAULT false NOT NULL,
    highlights text NOT NULL,
    color public.horse_color DEFAULT 'bay'::public.horse_color NOT NULL,
    height numeric(4,2) DEFAULT 0.0 NOT NULL,
    face_marking public.horse_face_marking,
    lf_leg_marking public.horse_leg_marking,
    lh_leg_marking public.horse_leg_marking,
    rf_leg_marking public.horse_leg_marking,
    rh_leg_marking public.horse_leg_marking,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    date_of_birth date NOT NULL
);


--
-- Name: COLUMN famous_stud_nominations.color; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.famous_stud_nominations.color IS 'bay, black, blood_bay, blue_roan, brown, chestnut, dapple_grey, dark_bay, dark_grey, flea_bitten_grey, grey, light_bay, light_chestnut, light_grey, liver_chestnut, mahogany_bay, red_chestnut, strawberry_roan';


--
-- Name: COLUMN famous_stud_nominations.face_marking; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.famous_stud_nominations.face_marking IS 'bald_face, blaze, snip, star, star_snip, star_stripe, star_stripe_snip, stripe, stripe_snip';


--
-- Name: COLUMN famous_stud_nominations.lf_leg_marking; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.famous_stud_nominations.lf_leg_marking IS 'coronet, ermine, sock, stocking';


--
-- Name: COLUMN famous_stud_nominations.lh_leg_marking; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.famous_stud_nominations.lh_leg_marking IS 'coronet, ermine, sock, stocking';


--
-- Name: COLUMN famous_stud_nominations.rf_leg_marking; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.famous_stud_nominations.rf_leg_marking IS 'coronet, ermine, sock, stocking';


--
-- Name: COLUMN famous_stud_nominations.rh_leg_marking; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.famous_stud_nominations.rh_leg_marking IS 'coronet, ermine, sock, stocking';


--
-- Name: famous_stud_nominations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.famous_stud_nominations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: famous_stud_nominations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.famous_stud_nominations_id_seq OWNED BY public.famous_stud_nominations.id;


--
-- Name: famous_stud_votes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.famous_stud_votes (
    id bigint NOT NULL,
    subject_type character varying NOT NULL,
    subject_id bigint NOT NULL,
    voter_id bigint NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: famous_stud_votes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.famous_stud_votes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: famous_stud_votes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.famous_stud_votes_id_seq OWNED BY public.famous_stud_votes.id;


--
-- Name: famous_studs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.famous_studs (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: famous_studs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.famous_studs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: famous_studs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.famous_studs_id_seq OWNED BY public.famous_studs.id;


--
-- Name: friendly_id_slugs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.friendly_id_slugs (
    id bigint NOT NULL,
    slug character varying NOT NULL,
    sluggable_id integer NOT NULL,
    sluggable_type character varying(50),
    scope character varying,
    created_at timestamp(6) with time zone
);


--
-- Name: friendly_id_slugs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.friendly_id_slugs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: friendly_id_slugs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.friendly_id_slugs_id_seq OWNED BY public.friendly_id_slugs.id;


--
-- Name: future_events; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.future_events (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    event_type public.future_event_types NOT NULL,
    date date NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: COLUMN future_events.event_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.future_events.event_type IS 'retire, die, nominate';


--
-- Name: future_events_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.future_events_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: future_events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.future_events_id_seq OWNED BY public.future_events.id;


--
-- Name: future_race_entries; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.future_race_entries (
    id bigint NOT NULL,
    race_id bigint NOT NULL,
    date date NOT NULL,
    horse_id bigint NOT NULL,
    equipment integer DEFAULT 0 NOT NULL,
    first_jockey_id bigint,
    second_jockey_id bigint,
    third_jockey_id bigint,
    racing_style public.racing_style,
    auto_enter boolean DEFAULT false NOT NULL,
    auto_ship boolean DEFAULT false NOT NULL,
    ship_mode public.shipping_mode,
    ship_when_entries_open boolean DEFAULT false NOT NULL,
    ship_when_horse_is_entered boolean DEFAULT false NOT NULL,
    ship_only_if_horse_is_entered boolean DEFAULT false NOT NULL,
    ship_date date,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    stable_id bigint NOT NULL,
    entry_status public.future_entry_statuses,
    entry_error public.future_entry_errors
);


--
-- Name: COLUMN future_race_entries.racing_style; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.future_race_entries.racing_style IS 'leading,off_pace,midpack,closing';


--
-- Name: COLUMN future_race_entries.ship_mode; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.future_race_entries.ship_mode IS 'road, air';


--
-- Name: COLUMN future_race_entries.entry_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.future_race_entries.entry_status IS 'entered,errored,skipped';


--
-- Name: COLUMN future_race_entries.entry_error; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.future_race_entries.entry_error IS 'race_full,not_at_track,already_entered,not_qualified,max_entries,cannot_afford_shipping,cannot_ship_in_time,cannot_afford_entry';


--
-- Name: future_race_entries_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.future_race_entries_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: future_race_entries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.future_race_entries_id_seq OWNED BY public.future_race_entries.id;


--
-- Name: game_activity_points; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.game_activity_points (
    id bigint NOT NULL,
    activity_type public.activity_type NOT NULL,
    first_year_points integer DEFAULT 0 NOT NULL,
    older_year_points integer DEFAULT 0 NOT NULL,
    second_year_points integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: COLUMN game_activity_points.activity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.game_activity_points.activity_type IS 'color_war, auction, selling, buying, breeding, claiming, entering, redeem';


--
-- Name: game_activity_points_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.game_activity_points_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: game_activity_points_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.game_activity_points_id_seq OWNED BY public.game_activity_points.id;


--
-- Name: game_alerts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.game_alerts (
    id bigint NOT NULL,
    display_to_newbies boolean DEFAULT true NOT NULL,
    display_to_non_newbies boolean DEFAULT true NOT NULL,
    end_time timestamp with time zone,
    message text NOT NULL,
    start_time timestamp with time zone NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: game_alerts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.game_alerts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: game_alerts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.game_alerts_id_seq OWNED BY public.game_alerts.id;


--
-- Name: good_job_batches; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.good_job_batches (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    description text,
    serialized_properties jsonb,
    on_finish text,
    on_success text,
    on_discard text,
    callback_queue_name text,
    callback_priority integer,
    enqueued_at timestamp(6) with time zone,
    discarded_at timestamp(6) with time zone,
    finished_at timestamp(6) with time zone,
    jobs_finished_at timestamp(6) with time zone
);


--
-- Name: good_job_concurrency_claims; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.good_job_concurrency_claims (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    job_id uuid NOT NULL,
    locked_by_id uuid,
    state smallint NOT NULL,
    key text NOT NULL
);


--
-- Name: good_job_executions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.good_job_executions (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    active_job_id uuid NOT NULL,
    job_class text,
    queue_name text,
    serialized_params jsonb,
    scheduled_at timestamp(6) with time zone,
    finished_at timestamp(6) with time zone,
    error text,
    error_event smallint,
    error_backtrace text[],
    process_id uuid,
    duration interval
);


--
-- Name: good_job_processes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.good_job_processes (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    state jsonb,
    lock_type smallint
);


--
-- Name: good_job_settings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.good_job_settings (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    key text,
    value jsonb
);


--
-- Name: good_jobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.good_jobs (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    queue_name text,
    priority integer,
    serialized_params jsonb,
    scheduled_at timestamp(6) with time zone,
    performed_at timestamp(6) with time zone,
    finished_at timestamp(6) with time zone,
    error text,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    active_job_id uuid,
    concurrency_key text,
    cron_key text,
    retried_good_job_id uuid,
    cron_at timestamp(6) with time zone,
    batch_id uuid,
    batch_callback_id uuid,
    is_discrete boolean,
    executions_count integer,
    job_class text,
    error_event smallint,
    labels text[],
    locked_by_id uuid,
    locked_at timestamp(6) with time zone,
    lock_type smallint
);


--
-- Name: historical_injuries; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.historical_injuries (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    date date NOT NULL,
    injury_type public.injury_types NOT NULL,
    leg public.legs,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: historical_injuries_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.historical_injuries_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: historical_injuries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.historical_injuries_id_seq OWNED BY public.historical_injuries.id;


--
-- Name: horse_appearances; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.horse_appearances (
    id bigint NOT NULL,
    birth_height numeric(4,2) DEFAULT 0.0 NOT NULL,
    current_height numeric(4,2) DEFAULT 0.0 NOT NULL,
    max_height numeric(4,2) DEFAULT 0.0 NOT NULL,
    color public.horse_color DEFAULT 'bay'::public.horse_color NOT NULL,
    rf_leg_marking public.horse_leg_marking,
    lf_leg_marking public.horse_leg_marking,
    rh_leg_marking public.horse_leg_marking,
    lh_leg_marking public.horse_leg_marking,
    face_marking public.horse_face_marking,
    face_image character varying,
    horse_id bigint NOT NULL,
    lf_leg_image character varying,
    lh_leg_image character varying,
    rf_leg_image character varying,
    rh_leg_image character varying,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    CONSTRAINT current_height_must_be_valid CHECK ((current_height >= birth_height)),
    CONSTRAINT max_height_must_be_valid CHECK ((max_height >= current_height))
);


--
-- Name: COLUMN horse_appearances.color; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.horse_appearances.color IS 'bay, black, blood_bay, blue_roan, brown, chestnut, dapple_grey, dark_bay, dark_grey, flea_bitten_grey, grey, light_bay, light_chestnut, light_grey, liver_chestnut, mahogany_bay, red_chestnut, strawberry_roan';


--
-- Name: COLUMN horse_appearances.rf_leg_marking; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.horse_appearances.rf_leg_marking IS 'coronet, ermine, sock, stocking';


--
-- Name: COLUMN horse_appearances.lf_leg_marking; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.horse_appearances.lf_leg_marking IS 'coronet, ermine, sock, stocking';


--
-- Name: COLUMN horse_appearances.rh_leg_marking; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.horse_appearances.rh_leg_marking IS 'coronet, ermine, sock, stocking';


--
-- Name: COLUMN horse_appearances.lh_leg_marking; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.horse_appearances.lh_leg_marking IS 'coronet, ermine, sock, stocking';


--
-- Name: COLUMN horse_appearances.face_marking; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.horse_appearances.face_marking IS 'bald_face, blaze, snip, star, star_snip, star_stripe, star_stripe_snip, stripe, stripe_snip';


--
-- Name: horse_appearances_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.horse_appearances_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: horse_appearances_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.horse_appearances_id_seq OWNED BY public.horse_appearances.id;


--
-- Name: horse_attributes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.horse_attributes (
    id bigint NOT NULL,
    track_record character varying DEFAULT 'Unraced'::character varying NOT NULL,
    title character varying,
    breeding_record public.breed_record DEFAULT 'none'::public.breed_record NOT NULL,
    dosage_text character varying,
    string character varying,
    horse_id bigint NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: COLUMN horse_attributes.breeding_record; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.horse_attributes.breeding_record IS 'none, bronze, silver, gold, platinum';


--
-- Name: horse_attributes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.horse_attributes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: horse_attributes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.horse_attributes_id_seq OWNED BY public.horse_attributes.id;


--
-- Name: horse_comments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.horse_comments (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    stable_id bigint NOT NULL,
    comment text NOT NULL,
    private boolean DEFAULT true NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    title character varying
);


--
-- Name: horse_comments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.horse_comments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: horse_comments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.horse_comments_id_seq OWNED BY public.horse_comments.id;


--
-- Name: horse_events; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.horse_events (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    event_type public.horse_event_types,
    date date NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: COLUMN horse_events.event_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.horse_events.event_type IS 'gelded,switched_to_sc,retired_racing,retired_breeding';


--
-- Name: horse_events_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.horse_events_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: horse_events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.horse_events_id_seq OWNED BY public.horse_events.id;


--
-- Name: horse_genetics; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.horse_genetics (
    id bigint NOT NULL,
    allele character varying(32) NOT NULL,
    horse_id bigint NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    soundness integer DEFAULT 0 NOT NULL,
    quality integer DEFAULT 0 NOT NULL
);


--
-- Name: horse_genetics_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.horse_genetics_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: horse_genetics_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.horse_genetics_id_seq OWNED BY public.horse_genetics.id;


--
-- Name: horse_jockey_relationships; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.horse_jockey_relationships (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    jockey_id bigint NOT NULL,
    experience integer DEFAULT 0 NOT NULL,
    happiness integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: horse_jockey_relationships_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.horse_jockey_relationships_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: horse_jockey_relationships_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.horse_jockey_relationships_id_seq OWNED BY public.horse_jockey_relationships.id;


--
-- Name: horse_sales; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.horse_sales (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    date date NOT NULL,
    seller_id bigint NOT NULL,
    buyer_id bigint NOT NULL,
    price integer DEFAULT 0 NOT NULL,
    private boolean DEFAULT true NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: horse_sales_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.horse_sales_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: horse_sales_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.horse_sales_id_seq OWNED BY public.horse_sales.id;


--
-- Name: horses_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.horses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: horses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.horses_id_seq OWNED BY public.horses.id;


--
-- Name: injuries; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.injuries (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    date date NOT NULL,
    injury_type public.injury_types NOT NULL,
    rest_date date NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: injuries_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.injuries_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: injuries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.injuries_id_seq OWNED BY public.injuries.id;


--
-- Name: job_stats; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.job_stats (
    id bigint NOT NULL,
    name character varying NOT NULL,
    last_run_at timestamp(6) with time zone,
    outcome jsonb,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: job_stats_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.job_stats_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: job_stats_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.job_stats_id_seq OWNED BY public.job_stats.id;


--
-- Name: jockeys; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.jockeys (
    id bigint NOT NULL,
    public_id character varying(12),
    first_name character varying NOT NULL,
    last_name character varying NOT NULL,
    date_of_birth date NOT NULL,
    status public.jockey_status,
    jockey_type public.jockey_type,
    height_in_inches integer NOT NULL,
    weight integer NOT NULL,
    slug character varying,
    gender public.jockey_gender,
    acceleration integer NOT NULL,
    average_speed integer NOT NULL,
    break_speed integer NOT NULL,
    closing integer NOT NULL,
    consistency integer NOT NULL,
    courage integer NOT NULL,
    dirt integer NOT NULL,
    experience integer NOT NULL,
    experience_rate integer NOT NULL,
    fast integer NOT NULL,
    good integer NOT NULL,
    "leading" integer NOT NULL,
    legacy_id integer NOT NULL,
    loaf_threshold integer NOT NULL,
    looking integer NOT NULL,
    max_speed integer NOT NULL,
    midpack integer NOT NULL,
    min_speed integer NOT NULL,
    off_pace integer NOT NULL,
    pissy integer NOT NULL,
    rating integer NOT NULL,
    slow integer NOT NULL,
    steeplechase integer NOT NULL,
    strength integer NOT NULL,
    traffic integer NOT NULL,
    turf integer NOT NULL,
    turning integer NOT NULL,
    wet integer NOT NULL,
    whip_seconds integer NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: COLUMN jockeys.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.jockeys.status IS 'apprentice, veteran, retired';


--
-- Name: COLUMN jockeys.jockey_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.jockeys.jockey_type IS 'flat, jump';


--
-- Name: COLUMN jockeys.gender; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.jockeys.gender IS 'male, female';


--
-- Name: jockeys_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.jockeys_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: jockeys_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.jockeys_id_seq OWNED BY public.jockeys.id;


--
-- Name: jump_trials; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.jump_trials (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    jockey_id bigint NOT NULL,
    date date NOT NULL,
    condition public.track_condition NOT NULL,
    racetrack_id bigint NOT NULL,
    distance integer DEFAULT 0 NOT NULL,
    comment_id bigint NOT NULL,
    time_in_seconds integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: jump_trials_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.jump_trials_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: jump_trials_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.jump_trials_id_seq OWNED BY public.jump_trials.id;


--
-- Name: lease_offers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lease_offers (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    owner_id bigint NOT NULL,
    leaser_id bigint,
    new_members_only boolean DEFAULT false NOT NULL,
    offer_start_date date NOT NULL,
    duration_months integer NOT NULL,
    fee integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: lease_offers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.lease_offers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: lease_offers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.lease_offers_id_seq OWNED BY public.lease_offers.id;


--
-- Name: lease_termination_requests; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lease_termination_requests (
    id bigint NOT NULL,
    lease_id bigint NOT NULL,
    leaser_accepted_end boolean DEFAULT false NOT NULL,
    owner_accepted_end boolean DEFAULT false NOT NULL,
    leaser_accepted_refund boolean DEFAULT false NOT NULL,
    owner_accepted_refund boolean DEFAULT false NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: lease_termination_requests_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.lease_termination_requests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: lease_termination_requests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.lease_termination_requests_id_seq OWNED BY public.lease_termination_requests.id;


--
-- Name: leases; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.leases (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    owner_id bigint NOT NULL,
    leaser_id bigint NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    fee integer DEFAULT 0 NOT NULL,
    early_termination_date date,
    active boolean DEFAULT true NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: leases_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.leases_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: leases_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.leases_id_seq OWNED BY public.leases.id;


--
-- Name: racetracks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.racetracks (
    id bigint NOT NULL,
    name character varying NOT NULL,
    slug character varying,
    public_id character varying(12),
    latitude numeric NOT NULL,
    longitude numeric NOT NULL,
    location_id bigint NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: location_race_records; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.location_race_records AS
 SELECT rr.horse_id,
    rt.name,
    count(rr.id) AS starts,
    sum(
        CASE
            WHEN (r.race_type = 'stakes'::public.race_type) THEN 1
            ELSE 0
        END) AS stakes_starts,
    sum(
        CASE rr.finish_position
            WHEN 1 THEN 1
            ELSE 0
        END) AS wins,
    sum(
        CASE
            WHEN ((r.race_type = 'stakes'::public.race_type) AND (rr.finish_position = 1)) THEN 1
            ELSE 0
        END) AS stakes_wins,
    sum(
        CASE rr.finish_position
            WHEN 2 THEN 1
            ELSE 0
        END) AS seconds,
    sum(
        CASE
            WHEN ((r.race_type = 'stakes'::public.race_type) AND (rr.finish_position = 2)) THEN 1
            ELSE 0
        END) AS stakes_seconds,
    sum(
        CASE rr.finish_position
            WHEN 3 THEN 1
            ELSE 0
        END) AS thirds,
    sum(
        CASE
            WHEN ((r.race_type = 'stakes'::public.race_type) AND (rr.finish_position = 3)) THEN 1
            ELSE 0
        END) AS stakes_thirds,
    sum(
        CASE rr.finish_position
            WHEN 4 THEN 1
            ELSE 0
        END) AS fourths,
    sum(
        CASE
            WHEN ((r.race_type = 'stakes'::public.race_type) AND (rr.finish_position = 4)) THEN 1
            ELSE 0
        END) AS stakes_fourths
   FROM (((public.race_result_horses rr
     LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
     LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
     LEFT JOIN public.racetracks rt ON ((ts.racetrack_id = rt.id)))
  GROUP BY rr.horse_id, rt.name;


--
-- Name: locations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.locations (
    id bigint NOT NULL,
    country character varying NOT NULL,
    county character varying,
    name character varying NOT NULL,
    state character varying,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    has_farm boolean DEFAULT true NOT NULL
);


--
-- Name: locations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.locations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: locations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.locations_id_seq OWNED BY public.locations.id;


--
-- Name: notifications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.notifications (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    read_at timestamp(6) with time zone,
    params jsonb,
    type character varying,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: notifications_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.notifications_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: notifications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.notifications_id_seq OWNED BY public.notifications.id;


--
-- Name: pg_search_documents; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pg_search_documents (
    id bigint NOT NULL,
    content text,
    searchable_type character varying NOT NULL,
    searchable_id bigint NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: pg_search_documents_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.pg_search_documents_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pg_search_documents_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.pg_search_documents_id_seq OWNED BY public.pg_search_documents.id;


--
-- Name: race_entries; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.race_entries (
    id bigint NOT NULL,
    race_id bigint NOT NULL,
    date date NOT NULL,
    horse_id bigint NOT NULL,
    equipment integer DEFAULT 0 NOT NULL,
    post_parade integer DEFAULT 0 NOT NULL,
    jockey_id bigint,
    first_jockey_id bigint,
    second_jockey_id bigint,
    third_jockey_id bigint,
    racing_style public.racing_style,
    odd_id bigint,
    weight integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    stable_id bigint NOT NULL
);


--
-- Name: COLUMN race_entries.racing_style; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.race_entries.racing_style IS 'leading,off_pace,midpack,closing';


--
-- Name: race_entries_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.race_entries_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: race_entries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.race_entries_id_seq OWNED BY public.race_entries.id;


--
-- Name: race_odds; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.race_odds (
    id bigint NOT NULL,
    display character varying NOT NULL,
    value numeric(3,1) NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: race_odds_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.race_odds_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: race_odds_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.race_odds_id_seq OWNED BY public.race_odds.id;


--
-- Name: race_options_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.race_options_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: race_options_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.race_options_id_seq OWNED BY public.race_options.id;


--
-- Name: race_qualifications; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.race_qualifications AS
 SELECT h.id AS horse_id,
        CASE ( SELECT count(*) AS count
               FROM public.lifetime_race_records
              WHERE ((lifetime_race_records.horse_id = h.id) AND (lifetime_race_records.wins = 0)))
            WHEN 1 THEN true
            ELSE
            CASE ( SELECT count(*) AS count
                   FROM public.lifetime_race_records
                  WHERE (lifetime_race_records.horse_id = h.id))
                WHEN 1 THEN false
                ELSE true
            END
        END AS maiden_qualified,
        CASE
            WHEN (claiming_races.starts >= 3) THEN true
            ELSE false
        END AS claiming_qualified,
        CASE ( SELECT count(r.id) AS count
               FROM (public.race_result_horses rr
                 LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
              WHERE ((rr.horse_id = h.id) AND (r.date >= (CURRENT_DATE - '1 year'::interval)) AND (r.race_type = 'claiming'::public.race_type)))
            WHEN 0 THEN false
            ELSE true
        END AS starter_allowance_qualified,
        CASE
            WHEN (allowance_wins.wins >= 1) THEN false
            ELSE true
        END AS nw1_allowance_qualified,
        CASE
            WHEN (allowance_wins.wins >= 2) THEN false
            ELSE true
        END AS nw2_allowance_qualified,
        CASE
            WHEN (allowance_wins.wins >= 3) THEN false
            ELSE true
        END AS nw3_allowance_qualified,
        CASE ( SELECT count(r.id) AS count
               FROM (public.race_result_horses rr
                 LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
              WHERE ((rr.horse_id = h.id) AND (rr.finish_position <= 3) AND (r.race_type = 'allowance'::public.race_type)))
            WHEN 0 THEN false
            ELSE true
        END AS allowance_placed,
        CASE ( SELECT count(r.id) AS count
               FROM (public.race_result_horses rr
                 LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
              WHERE ((rr.horse_id = h.id) AND (rr.finish_position <= 3) AND (r.race_type = 'stakes'::public.race_type)))
            WHEN 0 THEN false
            ELSE true
        END AS stakes_placed
   FROM ((public.horses h
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type, 'stakes'::public.race_type])))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((r.id = rr.race_id)))
          WHERE (r.date > GREATEST(( SELECT max(hs.date) AS sale_date
                   FROM public.horse_sales hs
                  WHERE (hs.horse_id = rr.horse_id)), ( SELECT horses.date_of_birth
                   FROM public.horses
                  WHERE (horses.id = rr.horse_id))))
          GROUP BY rr.horse_id) claiming_races ON ((h.id = claiming_races.horse_id)))
  WHERE (((h.type)::text = 'Horses::Horse::Racehorse'::text) AND (h.state = 'active'::public.horse_states))
  WITH NO DATA;


--
-- Name: race_result_horses_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.race_result_horses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: race_result_horses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.race_result_horses_id_seq OWNED BY public.race_result_horses.id;


--
-- Name: race_results_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.race_results_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: race_results_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.race_results_id_seq OWNED BY public.race_results.id;


--
-- Name: race_schedules_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.race_schedules_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: race_schedules_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.race_schedules_id_seq OWNED BY public.race_schedules.id;


--
-- Name: race_series; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.race_series (
    id bigint NOT NULL,
    title character varying NOT NULL,
    first_race_id bigint NOT NULL,
    second_race_id bigint NOT NULL,
    third_race_id bigint NOT NULL,
    age public.race_age NOT NULL,
    female_only boolean DEFAULT false NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: race_series_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.race_series_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: race_series_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.race_series_id_seq OWNED BY public.race_series.id;


--
-- Name: race_series_winners; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.race_series_winners (
    id bigint NOT NULL,
    series_id bigint NOT NULL,
    horse_id bigint NOT NULL,
    year integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: race_series_winners_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.race_series_winners_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: race_series_winners_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.race_series_winners_id_seq OWNED BY public.race_series_winners.id;


--
-- Name: race_type_race_records; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.race_type_race_records AS
 SELECT h.id AS horse_id,
    COALESCE(maiden_starts.starts, (0)::bigint) AS maiden_starts,
    COALESCE(maiden_wins.wins, (0)::bigint) AS maiden_wins,
    COALESCE(maiden_seconds.seconds, (0)::bigint) AS maiden_seconds,
    COALESCE(maiden_thirds.thirds, (0)::bigint) AS maiden_thirds,
    COALESCE(maiden_fourths.fourths, (0)::bigint) AS maiden_fourths,
    COALESCE(claiming_starts.starts, (0)::bigint) AS claiming_starts,
    COALESCE(claiming_wins.wins, (0)::bigint) AS claiming_wins,
    COALESCE(claiming_seconds.seconds, (0)::bigint) AS claiming_seconds,
    COALESCE(claiming_thirds.thirds, (0)::bigint) AS claiming_thirds,
    COALESCE(claiming_fourths.fourths, (0)::bigint) AS claiming_fourths,
    COALESCE(allowance_starts.starts, (0)::bigint) AS allowance_starts,
    COALESCE(allowance_wins.wins, (0)::bigint) AS allowance_wins,
    COALESCE(allowance_seconds.seconds, (0)::bigint) AS allowance_seconds,
    COALESCE(allowance_thirds.thirds, (0)::bigint) AS allowance_thirds,
    COALESCE(allowance_fourths.fourths, (0)::bigint) AS allowance_fourths,
    COALESCE(ungraded_starts.starts, (0)::bigint) AS ungraded_starts,
    COALESCE(ungraded_wins.wins, (0)::bigint) AS ungraded_wins,
    COALESCE(ungraded_seconds.seconds, (0)::bigint) AS ungraded_seconds,
    COALESCE(ungraded_thirds.thirds, (0)::bigint) AS ungraded_thirds,
    COALESCE(ungraded_fourths.fourths, (0)::bigint) AS ungraded_fourths,
    COALESCE(grade_3_starts.starts, (0)::bigint) AS grade_3_starts,
    COALESCE(grade_3_wins.wins, (0)::bigint) AS grade_3_wins,
    COALESCE(grade_3_seconds.seconds, (0)::bigint) AS grade_3_seconds,
    COALESCE(grade_3_thirds.thirds, (0)::bigint) AS grade_3_thirds,
    COALESCE(grade_3_fourths.fourths, (0)::bigint) AS grade_3_fourths,
    COALESCE(grade_2_starts.starts, (0)::bigint) AS grade_2_starts,
    COALESCE(grade_2_wins.wins, (0)::bigint) AS grade_2_wins,
    COALESCE(grade_2_seconds.seconds, (0)::bigint) AS grade_2_seconds,
    COALESCE(grade_2_thirds.thirds, (0)::bigint) AS grade_2_thirds,
    COALESCE(grade_2_fourths.fourths, (0)::bigint) AS grade_2_fourths,
    COALESCE(grade_1_starts.starts, (0)::bigint) AS grade_1_starts,
    COALESCE(grade_1_wins.wins, (0)::bigint) AS grade_1_wins,
    COALESCE(grade_1_seconds.seconds, (0)::bigint) AS grade_1_seconds,
    COALESCE(grade_1_thirds.thirds, (0)::bigint) AS grade_1_thirds,
    COALESCE(grade_1_fourths.fourths, (0)::bigint) AS grade_1_fourths
   FROM (((((((((((((((((((((((((((((((((((public.horses h
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE (r.race_type = 'maiden'::public.race_type)
          GROUP BY rr.horse_id) maiden_starts ON ((h.id = maiden_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'maiden'::public.race_type))
          GROUP BY rr.horse_id) maiden_wins ON ((h.id = maiden_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'maiden'::public.race_type))
          GROUP BY rr.horse_id) maiden_seconds ON ((h.id = maiden_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'maiden'::public.race_type))
          GROUP BY rr.horse_id) maiden_thirds ON ((h.id = maiden_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 4) AND (r.race_type = 'maiden'::public.race_type))
          GROUP BY rr.horse_id) maiden_fourths ON ((h.id = maiden_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE (r.race_type = 'claiming'::public.race_type)
          GROUP BY rr.horse_id) claiming_starts ON ((h.id = claiming_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'claiming'::public.race_type))
          GROUP BY rr.horse_id) claiming_wins ON ((h.id = claiming_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'claiming'::public.race_type))
          GROUP BY rr.horse_id) claiming_seconds ON ((h.id = claiming_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'claiming'::public.race_type))
          GROUP BY rr.horse_id) claiming_thirds ON ((h.id = claiming_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 4) AND (r.race_type = 'claiming'::public.race_type))
          GROUP BY rr.horse_id) claiming_fourths ON ((h.id = claiming_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type]))
          GROUP BY rr.horse_id) allowance_starts ON ((h.id = allowance_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])))
          GROUP BY rr.horse_id) allowance_wins ON ((h.id = allowance_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])))
          GROUP BY rr.horse_id) allowance_seconds ON ((h.id = allowance_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])))
          GROUP BY rr.horse_id) allowance_thirds ON ((h.id = allowance_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 4) AND (r.race_type = ANY (ARRAY['starter_allowance'::public.race_type, 'nw1_allowance'::public.race_type, 'nw2_allowance'::public.race_type, 'nw3_allowance'::public.race_type, 'allowance'::public.race_type])))
          GROUP BY rr.horse_id) allowance_fourths ON ((h.id = allowance_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Ungraded'::public.race_grade))
          GROUP BY rr.horse_id) ungraded_starts ON ((h.id = ungraded_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Ungraded'::public.race_grade))
          GROUP BY rr.horse_id) ungraded_wins ON ((h.id = ungraded_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Ungraded'::public.race_grade))
          GROUP BY rr.horse_id) ungraded_seconds ON ((h.id = ungraded_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Ungraded'::public.race_grade))
          GROUP BY rr.horse_id) ungraded_thirds ON ((h.id = ungraded_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 4) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Ungraded'::public.race_grade))
          GROUP BY rr.horse_id) ungraded_fourths ON ((h.id = ungraded_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 3'::public.race_grade))
          GROUP BY rr.horse_id) grade_3_starts ON ((h.id = grade_3_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 3'::public.race_grade))
          GROUP BY rr.horse_id) grade_3_wins ON ((h.id = grade_3_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 3'::public.race_grade))
          GROUP BY rr.horse_id) grade_3_seconds ON ((h.id = grade_3_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 3'::public.race_grade))
          GROUP BY rr.horse_id) grade_3_thirds ON ((h.id = grade_3_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 4) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 3'::public.race_grade))
          GROUP BY rr.horse_id) grade_3_fourths ON ((h.id = grade_3_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 2'::public.race_grade))
          GROUP BY rr.horse_id) grade_2_starts ON ((h.id = grade_2_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 2'::public.race_grade))
          GROUP BY rr.horse_id) grade_2_wins ON ((h.id = grade_2_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 2'::public.race_grade))
          GROUP BY rr.horse_id) grade_2_seconds ON ((h.id = grade_2_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 2'::public.race_grade))
          GROUP BY rr.horse_id) grade_2_thirds ON ((h.id = grade_2_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 4) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 2'::public.race_grade))
          GROUP BY rr.horse_id) grade_2_fourths ON ((h.id = grade_2_fourths.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS starts,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 1'::public.race_grade))
          GROUP BY rr.horse_id) grade_1_starts ON ((h.id = grade_1_starts.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS wins,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 1) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 1'::public.race_grade))
          GROUP BY rr.horse_id) grade_1_wins ON ((h.id = grade_1_wins.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS seconds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 2) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 1'::public.race_grade))
          GROUP BY rr.horse_id) grade_1_seconds ON ((h.id = grade_1_seconds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS thirds,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 3) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 1'::public.race_grade))
          GROUP BY rr.horse_id) grade_1_thirds ON ((h.id = grade_1_thirds.horse_id)))
     LEFT JOIN ( SELECT count(r.id) AS fourths,
            rr.horse_id
           FROM (public.race_result_horses rr
             LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
          WHERE ((rr.finish_position = 4) AND (r.race_type = 'stakes'::public.race_type) AND (r.grade = 'Grade 1'::public.race_grade))
          GROUP BY rr.horse_id) grade_1_fourths ON ((h.id = grade_1_fourths.horse_id)));


--
-- Name: racehorse_metadata; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.racehorse_metadata (
    id bigint CONSTRAINT racehorse_stats_id_not_null NOT NULL,
    horse_id bigint CONSTRAINT racehorse_stats_horse_id_not_null NOT NULL,
    last_raced_at date,
    last_rested_at date,
    last_shipped_at date,
    energy_grade character varying DEFAULT 'F'::character varying CONSTRAINT racehorse_stats_energy_grade_not_null NOT NULL,
    fitness_grade character varying DEFAULT 'F'::character varying CONSTRAINT racehorse_stats_fitness_grade_not_null NOT NULL,
    racetrack_id bigint CONSTRAINT racehorse_stats_racetrack_id_not_null NOT NULL,
    at_home boolean DEFAULT true CONSTRAINT racehorse_stats_at_home_not_null NOT NULL,
    in_transit boolean DEFAULT false CONSTRAINT racehorse_stats_in_transit_not_null NOT NULL,
    created_at timestamp(6) with time zone CONSTRAINT racehorse_stats_created_at_not_null NOT NULL,
    updated_at timestamp(6) with time zone CONSTRAINT racehorse_stats_updated_at_not_null NOT NULL,
    rest_days_since_last_race integer DEFAULT 0 CONSTRAINT racehorse_stats_rest_days_since_last_race_not_null NOT NULL,
    workouts_since_last_race integer DEFAULT 0 CONSTRAINT racehorse_stats_workouts_since_last_race_not_null NOT NULL,
    location_id bigint,
    location_string character varying DEFAULT 'Farm'::character varying NOT NULL,
    last_injured_at date,
    currently_injured boolean DEFAULT false NOT NULL,
    latest_result_abbreviation character varying,
    next_entry_date date
);


--
-- Name: racehorse_metadata_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.racehorse_metadata_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: racehorse_metadata_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.racehorse_metadata_id_seq OWNED BY public.racehorse_metadata.id;


--
-- Name: racehorse_shipments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.racehorse_shipments (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    departure_date date NOT NULL,
    arrival_date date NOT NULL,
    mode public.shipping_mode NOT NULL,
    starting_location_id bigint NOT NULL,
    ending_location_id bigint NOT NULL,
    shipping_type public.shipping_type NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    scheduled boolean DEFAULT false NOT NULL
);


--
-- Name: COLUMN racehorse_shipments.mode; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.racehorse_shipments.mode IS 'road, air';


--
-- Name: COLUMN racehorse_shipments.shipping_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.racehorse_shipments.shipping_type IS 'track_to_track, farm_to_track, track_to_farm';


--
-- Name: racehorse_shipments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.racehorse_shipments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: racehorse_shipments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.racehorse_shipments_id_seq OWNED BY public.racehorse_shipments.id;


--
-- Name: racetracks_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.racetracks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: racetracks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.racetracks_id_seq OWNED BY public.racetracks.id;


--
-- Name: racing_stats; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.racing_stats (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    acceleration integer DEFAULT 0 NOT NULL,
    average_speed integer DEFAULT 0 NOT NULL,
    break_speed integer DEFAULT 0 NOT NULL,
    closing integer DEFAULT 0 NOT NULL,
    consistency integer DEFAULT 0 NOT NULL,
    courage integer DEFAULT 0 NOT NULL,
    desired_equipment integer DEFAULT 0 NOT NULL,
    dirt integer DEFAULT 0 NOT NULL,
    energy integer DEFAULT 0 NOT NULL,
    energy_minimum integer DEFAULT 0 NOT NULL,
    energy_regain integer DEFAULT 0 NOT NULL,
    fitness integer DEFAULT 0 NOT NULL,
    "leading" integer DEFAULT 0 NOT NULL,
    loaf_percent integer DEFAULT 0 NOT NULL,
    loaf_threshold integer DEFAULT 0 NOT NULL,
    max_speed integer DEFAULT 0 NOT NULL,
    midpack integer DEFAULT 0 NOT NULL,
    min_speed integer DEFAULT 0 NOT NULL,
    natural_energy_current double precision DEFAULT 0.0 NOT NULL,
    natural_energy_gain numeric(5,3) DEFAULT 0.0 NOT NULL,
    natural_energy_loss integer DEFAULT 0 NOT NULL,
    off_pace integer DEFAULT 0 NOT NULL,
    peak_end_date date NOT NULL,
    peak_start_date date NOT NULL,
    pissy integer DEFAULT 0 NOT NULL,
    ratability integer DEFAULT 0 NOT NULL,
    soundness integer DEFAULT 0 NOT NULL,
    stamina integer DEFAULT 0 NOT NULL,
    steeplechase integer DEFAULT 0 NOT NULL,
    strides_per_second numeric(5,3) DEFAULT 0.0 NOT NULL,
    sustain integer DEFAULT 0 NOT NULL,
    track_fast integer DEFAULT 0 NOT NULL,
    track_good integer DEFAULT 0 NOT NULL,
    track_slow integer DEFAULT 0 NOT NULL,
    track_wet integer DEFAULT 0 NOT NULL,
    traffic integer DEFAULT 0 NOT NULL,
    turf integer DEFAULT 0 NOT NULL,
    turning integer DEFAULT 0 NOT NULL,
    weight integer DEFAULT 0 NOT NULL,
    xp_current integer DEFAULT 0 NOT NULL,
    xp_rate integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: racing_stats_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.racing_stats_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: racing_stats_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.racing_stats_id_seq OWNED BY public.racing_stats.id;


--
-- Name: sale_offers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sale_offers (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    owner_id bigint NOT NULL,
    buyer_id bigint,
    new_members_only boolean DEFAULT false NOT NULL,
    offer_start_date date NOT NULL,
    price integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: sale_offers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.sale_offers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sale_offers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.sale_offers_id_seq OWNED BY public.sale_offers.id;


--
-- Name: schema_migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.schema_migrations (
    version character varying NOT NULL
);


--
-- Name: sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sessions (
    id bigint NOT NULL,
    session_id character varying NOT NULL,
    user_id integer,
    old_user_id uuid,
    data text,
    old_id uuid,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.sessions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.sessions_id_seq OWNED BY public.sessions.id;


--
-- Name: settings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.settings (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    theme character varying,
    locale character varying,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    dark_theme character varying,
    dark_mode boolean DEFAULT false NOT NULL,
    time_zone character varying DEFAULT 'America/New_York'::character varying NOT NULL,
    website jsonb DEFAULT '{}'::jsonb,
    racing jsonb DEFAULT '{}'::jsonb
);


--
-- Name: settings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.settings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: settings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.settings_id_seq OWNED BY public.settings.id;


--
-- Name: shipment_routes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.shipment_routes (
    id bigint NOT NULL,
    starting_location_id bigint NOT NULL,
    ending_location_id bigint NOT NULL,
    miles integer DEFAULT 0 NOT NULL,
    road_days integer,
    road_cost integer,
    air_days integer,
    air_cost integer,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: shipment_routes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.shipment_routes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: shipment_routes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.shipment_routes_id_seq OWNED BY public.shipment_routes.id;


--
-- Name: stable_race_records; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.stable_race_records AS
 SELECT rr.stable_id,
    (date_part('Year'::text, r.date))::integer AS year,
    ts.surface,
    (count(rr.id))::integer AS starts,
    (sum(
        CASE
            WHEN (r.race_type = 'stakes'::public.race_type) THEN 1
            ELSE 0
        END))::integer AS stakes_starts,
    (sum(
        CASE rr.finish_position
            WHEN 1 THEN 1
            ELSE 0
        END))::integer AS wins,
    (sum(
        CASE
            WHEN ((r.race_type = 'stakes'::public.race_type) AND (rr.finish_position = 1)) THEN 1
            ELSE 0
        END))::integer AS stakes_wins,
    (sum(
        CASE rr.finish_position
            WHEN 2 THEN 1
            ELSE 0
        END))::integer AS seconds,
    (sum(
        CASE
            WHEN ((r.race_type = 'stakes'::public.race_type) AND (rr.finish_position = 2)) THEN 1
            ELSE 0
        END))::integer AS stakes_seconds,
    (sum(
        CASE rr.finish_position
            WHEN 3 THEN 1
            ELSE 0
        END))::integer AS thirds,
    (sum(
        CASE
            WHEN ((r.race_type = 'stakes'::public.race_type) AND (rr.finish_position = 3)) THEN 1
            ELSE 0
        END))::integer AS stakes_thirds,
    (sum(
        CASE rr.finish_position
            WHEN 4 THEN 1
            ELSE 0
        END))::integer AS fourths,
    (sum(
        CASE
            WHEN ((r.race_type = 'stakes'::public.race_type) AND (rr.finish_position = 4)) THEN 1
            ELSE 0
        END))::integer AS stakes_fourths,
    sum(rr.earnings) AS earnings,
    sum(rr.points) AS points
   FROM ((public.race_result_horses rr
     LEFT JOIN public.race_results r ON ((rr.race_id = r.id)))
     LEFT JOIN public.track_surfaces ts ON ((r.surface_id = ts.id)))
  GROUP BY rr.stable_id, ((date_part('Year'::text, r.date))::integer), ts.surface
  WITH NO DATA;


--
-- Name: stable_annual_race_records; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.stable_annual_race_records AS
 SELECT stable_id,
    year,
    sum(starts) AS starts,
    sum(stakes_starts) AS stakes_starts,
    sum(wins) AS wins,
        CASE
            WHEN (sum(starts) > 0) THEN (((sum(wins))::double precision / (sum(starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS win_percent,
    sum(stakes_wins) AS stakes_wins,
        CASE
            WHEN (sum(stakes_starts) > 0) THEN (((sum(stakes_wins))::double precision / (sum(stakes_starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS stakes_win_percent,
    sum(seconds) AS seconds,
        CASE
            WHEN (sum(starts) > 0) THEN (((sum(seconds))::double precision / (sum(starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS second_percent,
    sum(stakes_seconds) AS stakes_seconds,
        CASE
            WHEN (sum(stakes_starts) > 0) THEN (((sum(stakes_seconds))::double precision / (sum(stakes_starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS stakes_second_percent,
    sum(thirds) AS thirds,
        CASE
            WHEN (sum(starts) > 0) THEN (((sum(thirds))::double precision / (sum(starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS third_percent,
    sum(stakes_thirds) AS stakes_thirds,
        CASE
            WHEN (sum(stakes_starts) > 0) THEN (((sum(stakes_thirds))::double precision / (sum(stakes_starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS stakes_third_percent,
    sum(fourths) AS fourths,
        CASE
            WHEN (sum(starts) > 0) THEN (((sum(fourths))::double precision / (sum(starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS fourth_percent,
    sum(stakes_fourths) AS stakes_fourths,
        CASE
            WHEN (sum(stakes_starts) > 0) THEN (((sum(stakes_fourths))::double precision / (sum(stakes_starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS stakes_fourth_percent,
        CASE
            WHEN (sum(starts) > 0) THEN (((((sum(wins) + sum(seconds)) + sum(thirds)))::double precision / (sum(starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS otb_percent,
        CASE
            WHEN (sum(stakes_starts) > 0) THEN (((((sum(stakes_wins) + sum(stakes_seconds)) + sum(stakes_thirds)))::double precision / (sum(stakes_starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS stakes_otb_percent,
    (sum(points))::bigint AS points,
    (sum(earnings))::bigint AS earnings
   FROM public.stable_race_records
  GROUP BY stable_id, year
  WITH NO DATA;


--
-- Name: stable_lifetime_race_records; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.stable_lifetime_race_records AS
 SELECT stable_id,
    min(year) AS start_year,
    max(year) AS end_year,
    sum(starts) AS starts,
    sum(stakes_starts) AS stakes_starts,
    sum(wins) AS wins,
        CASE
            WHEN (sum(starts) > 0) THEN (((sum(wins))::double precision / (sum(starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS win_percent,
    sum(stakes_wins) AS stakes_wins,
        CASE
            WHEN (sum(stakes_starts) > 0) THEN (((sum(stakes_wins))::double precision / (sum(stakes_starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS stakes_win_percent,
    sum(seconds) AS seconds,
        CASE
            WHEN (sum(starts) > 0) THEN (((sum(seconds))::double precision / (sum(starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS second_percent,
    (sum(stakes_seconds))::integer AS stakes_seconds,
        CASE
            WHEN (sum(stakes_starts) > 0) THEN (((sum(stakes_seconds))::double precision / (sum(stakes_starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS stakes_second_percent,
    (sum(thirds))::integer AS thirds,
        CASE
            WHEN (sum(starts) > 0) THEN (((sum(thirds))::double precision / (sum(starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS third_percent,
    (sum(stakes_thirds))::integer AS stakes_thirds,
        CASE
            WHEN (sum(stakes_starts) > 0) THEN (((sum(stakes_thirds))::double precision / (sum(stakes_starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS stakes_third_percent,
    (sum(fourths))::integer AS fourths,
        CASE
            WHEN (sum(starts) > 0) THEN (((sum(fourths))::double precision / (sum(starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS fourth_percent,
    (sum(stakes_fourths))::integer AS stakes_fourths,
        CASE
            WHEN (sum(stakes_starts) > 0) THEN (((sum(stakes_fourths))::double precision / (sum(stakes_starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS stakes_fourth_percent,
        CASE
            WHEN (sum(starts) > 0) THEN (((((sum(wins) + sum(seconds)) + sum(thirds)))::double precision / (sum(starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS otb_percent,
        CASE
            WHEN (sum(stakes_starts) > 0) THEN (((((sum(stakes_wins) + sum(stakes_seconds)) + sum(stakes_thirds)))::double precision / (sum(stakes_starts))::double precision) * (100)::double precision)
            ELSE (0.0)::double precision
        END AS stakes_otb_percent,
    (sum(points))::bigint AS points,
    (sum(earnings))::bigint AS earnings
   FROM public.stable_race_records
  GROUP BY stable_id
  WITH NO DATA;


--
-- Name: stable_notes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.stable_notes (
    id bigint NOT NULL,
    stable_id bigint NOT NULL,
    title character varying(200) NOT NULL,
    text text NOT NULL,
    private boolean DEFAULT true NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: stable_notes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.stable_notes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: stable_notes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.stable_notes_id_seq OWNED BY public.stable_notes.id;


--
-- Name: stables_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.stables_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: stables_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.stables_id_seq OWNED BY public.stables.id;


--
-- Name: stallion_options; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.stallion_options (
    id bigint NOT NULL,
    stud_id bigint NOT NULL,
    stud_fee integer DEFAULT 0 NOT NULL,
    outside_mares_allowed integer DEFAULT 0 NOT NULL,
    outside_mares_per_stable integer DEFAULT 0 NOT NULL,
    approval_required boolean DEFAULT false NOT NULL,
    breed_to_game_mares boolean DEFAULT false NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    outside_mares_count integer DEFAULT 0 NOT NULL,
    total_booked_count integer DEFAULT 0 NOT NULL
);


--
-- Name: stallion_options_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.stallion_options_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: stallion_options_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.stallion_options_id_seq OWNED BY public.stallion_options.id;


--
-- Name: stud_breeders_cup_nominations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.stud_breeders_cup_nominations (
    id bigint NOT NULL,
    stud_id bigint NOT NULL,
    year integer NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: stud_breeders_cup_nominations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.stud_breeders_cup_nominations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: stud_breeders_cup_nominations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.stud_breeders_cup_nominations_id_seq OWNED BY public.stud_breeders_cup_nominations.id;


--
-- Name: stud_foal_records; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.stud_foal_records AS
 SELECT h.id AS horse_id,
    ( SELECT count(DISTINCT date_part('Year'::text, horses.date_of_birth)) AS crops
           FROM public.horses
          WHERE ((horses.date_of_birth < CURRENT_DATE) AND (horses.sire_id = h.id))
          GROUP BY horses.sire_id) AS crops_count,
    (COALESCE(sum(foals.born), (0)::bigint))::integer AS born_foals_count,
    (COALESCE(sum(foals.unborn), (0)::bigint))::integer AS unborn_foals_count,
        CASE
            WHEN (COALESCE(sum(foals.born), (0)::bigint) > 0) THEN (COALESCE(sum(foals.stillborn), (0)::bigint))::integer
            ELSE 0
        END AS stillborn_foals_count,
        CASE
            WHEN (COALESCE(sum(foals.born), (0)::bigint) > 0) THEN (COALESCE(sum(foals.raced), (0)::bigint))::integer
            ELSE 0
        END AS raced_foals_count,
        CASE
            WHEN (COALESCE(sum(foals.born), (0)::bigint) > 0) THEN (COALESCE(sum(foals.winners), (0)::bigint))::integer
            ELSE 0
        END AS winning_foals_count,
        CASE
            WHEN (COALESCE(sum(foals.winners), (0)::bigint) > 0) THEN (COALESCE(sum(foals.stakes_winners), (0)::bigint))::integer
            ELSE 0
        END AS stakes_winning_foals_count,
        CASE
            WHEN (COALESCE(sum(foals.winners), (0)::bigint) > 0) THEN (COALESCE(sum(foals.multi_stakes_winners), (0)::bigint))::integer
            ELSE 0
        END AS multi_stakes_winning_foals_count,
        CASE
            WHEN (COALESCE(sum(foals.raced), (0)::bigint) > 0) THEN (COALESCE(sum(foals.millionaires), (0)::bigint))::integer
            ELSE 0
        END AS millionaire_foals_count,
        CASE
            WHEN (COALESCE(sum(foals.raced), (0)::bigint) > 0) THEN (COALESCE(sum(foals.multi_millionaires), (0)::bigint))::integer
            ELSE 0
        END AS multi_millionaire_foals_count,
    (COALESCE(sum(foals.races), (0)::bigint))::integer AS total_foal_races,
    (COALESCE(sum(foals.earnings), (0)::numeric))::bigint AS total_foal_earnings,
    (COALESCE(sum(foals.points), (0)::numeric))::integer AS total_foal_points,
    floor((sum(foals.earnings) / (sum(foals.raced))::numeric)) AS average_earnings,
        CASE
            WHEN (((sum(foals.points) / (sum(foals.races))::numeric) >= 8.1) AND (sum(foals.races) >= 500)) THEN 'platinum'::text
            WHEN (((sum(foals.points) / (sum(foals.races))::numeric) >= 5.1) AND (sum(foals.races) >= 300)) THEN 'gold'::text
            WHEN ((sum(foals.points) / (sum(foals.races))::numeric) >= 3.1) THEN 'silver'::text
            WHEN ((sum(foals.points) / (sum(foals.races))::numeric) >= 0.1) THEN 'bronze'::text
            ELSE NULL::text
        END AS breed_ranking,
    round((sum(foals.points) / (sum(foals.races))::numeric), 1) AS breed_ranking_points
   FROM (public.horses h
     LEFT JOIN ( SELECT
                CASE
                    WHEN (h2.date_of_birth > CURRENT_DATE) THEN 1
                    ELSE 0
                END AS unborn,
                CASE
                    WHEN (h2.date_of_birth <= CURRENT_DATE) THEN 1
                    ELSE 0
                END AS born,
                CASE
                    WHEN ((h2.date_of_birth <= CURRENT_DATE) AND (h2.date_of_birth = h2.date_of_death)) THEN 1
                    ELSE 0
                END AS stillborn,
                CASE
                    WHEN (lrr.starts > 0) THEN 1
                    ELSE 0
                END AS raced,
                CASE
                    WHEN (lrr.wins > 0) THEN 1
                    ELSE 0
                END AS winners,
                CASE
                    WHEN (lrr.stakes_wins >= 1) THEN 1
                    ELSE 0
                END AS stakes_winners,
                CASE
                    WHEN (lrr.stakes_wins > 1) THEN 1
                    ELSE 0
                END AS multi_stakes_winners,
                CASE
                    WHEN (lrr.earnings >= 1000000) THEN 1
                    ELSE 0
                END AS millionaires,
                CASE
                    WHEN (lrr.earnings >= 2000000) THEN 1
                    ELSE 0
                END AS multi_millionaires,
            lrr.starts AS races,
            lrr.earnings,
            lrr.points,
            h2.sire_id
           FROM (public.horses h2
             LEFT JOIN public.lifetime_race_records lrr ON ((h2.id = lrr.horse_id)))) foals ON ((h.id = foals.sire_id)))
  WHERE (((h.type)::text = 'Horses::Horse::Stud'::text) AND (h.gender = ANY (ARRAY['stallion'::public.horse_gender, 'gelding'::public.horse_gender])) AND ((h.date_of_death IS NULL) OR (h.date_of_birth <> h.date_of_death)))
  GROUP BY h.id
 HAVING ((COALESCE(sum(foals.born), (0)::bigint) + COALESCE(sum(foals.unborn), (0)::bigint)) > 0)
  WITH NO DATA;


--
-- Name: supplemental_breeders_cup_nominations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.supplemental_breeders_cup_nominations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: supplemental_breeders_cup_nominations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.supplemental_breeders_cup_nominations_id_seq OWNED BY public.supplemental_breeders_cup_nominations.id;


--
-- Name: surface_race_records; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.surface_race_records AS
 SELECT h.id AS horse_id,
    COALESCE(dirt.starts, 0) AS dirt_starts,
    COALESCE(dirt.stakes_starts, 0) AS dirt_stakes_starts,
    COALESCE(dirt.wins, 0) AS dirt_wins,
    COALESCE(dirt.stakes_wins, 0) AS dirt_stakes_wins,
    COALESCE(dirt.seconds, 0) AS dirt_seconds,
    COALESCE(dirt.stakes_seconds, 0) AS dirt_stakes_seconds,
    COALESCE(dirt.thirds, 0) AS dirt_thirds,
    COALESCE(dirt.stakes_thirds, 0) AS dirt_stakes_thirds,
    COALESCE(dirt.fourths, 0) AS dirt_fourths,
    COALESCE(dirt.stakes_fourths, 0) AS dirt_stakes_fourths,
    COALESCE(dirt.earnings, (0)::bigint) AS dirt_earnings,
    COALESCE(dirt.points, (0)::bigint) AS dirt_points,
    COALESCE(turf.starts, 0) AS turf_starts,
    COALESCE(turf.stakes_starts, 0) AS turf_stakes_starts,
    COALESCE(turf.wins, 0) AS turf_wins,
    COALESCE(turf.stakes_wins, 0) AS turf_stakes_wins,
    COALESCE(turf.seconds, 0) AS turf_seconds,
    COALESCE(turf.stakes_seconds, 0) AS turf_stakes_seconds,
    COALESCE(turf.thirds, 0) AS turf_thirds,
    COALESCE(turf.stakes_thirds, 0) AS turf_stakes_thirds,
    COALESCE(turf.fourths, 0) AS turf_fourths,
    COALESCE(turf.stakes_fourths, 0) AS turf_stakes_fourths,
    COALESCE(turf.earnings, (0)::bigint) AS turf_earnings,
    COALESCE(turf.points, (0)::bigint) AS turf_points,
    COALESCE(jump.starts, 0) AS jump_starts,
    COALESCE(jump.stakes_starts, 0) AS jump_stakes_starts,
    COALESCE(jump.wins, 0) AS jump_wins,
    COALESCE(jump.stakes_wins, 0) AS jump_stakes_wins,
    COALESCE(jump.seconds, 0) AS jump_seconds,
    COALESCE(jump.stakes_seconds, 0) AS jump_stakes_seconds,
    COALESCE(jump.thirds, 0) AS jump_thirds,
    COALESCE(jump.stakes_thirds, 0) AS jump_stakes_thirds,
    COALESCE(jump.fourths, 0) AS jump_fourths,
    COALESCE(jump.stakes_fourths, 0) AS jump_stakes_fourths,
    COALESCE(jump.earnings, (0)::bigint) AS jump_earnings,
    COALESCE(jump.points, (0)::bigint) AS jump_points
   FROM (((public.horses h
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.wins))::integer AS wins,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.seconds))::integer AS seconds,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.thirds))::integer AS thirds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            (sum(race_records.fourths))::integer AS fourths,
            (sum(race_records.stakes_fourths))::integer AS stakes_fourths,
            (sum(race_records.earnings))::bigint AS earnings,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE (race_records.surface = 'dirt'::public.track_surface)
          GROUP BY race_records.horse_id) dirt ON ((h.id = dirt.horse_id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.wins))::integer AS wins,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.seconds))::integer AS seconds,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.thirds))::integer AS thirds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            (sum(race_records.fourths))::integer AS fourths,
            (sum(race_records.stakes_fourths))::integer AS stakes_fourths,
            (sum(race_records.earnings))::bigint AS earnings,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE (race_records.surface = 'turf'::public.track_surface)
          GROUP BY race_records.horse_id) turf ON ((h.id = turf.horse_id)))
     LEFT JOIN ( SELECT race_records.horse_id,
            (sum(race_records.starts))::integer AS starts,
            (sum(race_records.stakes_starts))::integer AS stakes_starts,
            (sum(race_records.wins))::integer AS wins,
            (sum(race_records.stakes_wins))::integer AS stakes_wins,
            (sum(race_records.seconds))::integer AS seconds,
            (sum(race_records.stakes_seconds))::integer AS stakes_seconds,
            (sum(race_records.thirds))::integer AS thirds,
            (sum(race_records.stakes_thirds))::integer AS stakes_thirds,
            (sum(race_records.fourths))::integer AS fourths,
            (sum(race_records.stakes_fourths))::integer AS stakes_fourths,
            (sum(race_records.earnings))::bigint AS earnings,
            sum(race_records.points) AS points
           FROM public.race_records
          WHERE (race_records.surface = 'steeplechase'::public.track_surface)
          GROUP BY race_records.horse_id) jump ON ((h.id = jump.horse_id)))
  WHERE ((COALESCE(dirt.starts, 0) > 0) OR (COALESCE(turf.starts, 0) > 0) OR (COALESCE(jump.starts, 0) > 0));


--
-- Name: track_season_info; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.track_season_info (
    id bigint NOT NULL,
    location_id bigint NOT NULL,
    season public.season_list NOT NULL,
    fast_chance integer DEFAULT 0,
    good_chance integer DEFAULT 0,
    wet_chance integer DEFAULT 0,
    slow_chance integer DEFAULT 0,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: track_season_info_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.track_season_info_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: track_season_info_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.track_season_info_id_seq OWNED BY public.track_season_info.id;


--
-- Name: track_surfaces_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.track_surfaces_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: track_surfaces_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.track_surfaces_id_seq OWNED BY public.track_surfaces.id;


--
-- Name: training_schedules; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.training_schedules (
    id bigint NOT NULL,
    stable_id bigint NOT NULL,
    name character varying NOT NULL,
    horses_count integer DEFAULT 0 NOT NULL,
    description text,
    sunday_activities jsonb DEFAULT '{}'::jsonb NOT NULL,
    monday_activities jsonb DEFAULT '{}'::jsonb NOT NULL,
    tuesday_activities jsonb DEFAULT '{}'::jsonb NOT NULL,
    wednesday_activities jsonb DEFAULT '{}'::jsonb NOT NULL,
    thursday_activities jsonb DEFAULT '{}'::jsonb NOT NULL,
    friday_activities jsonb DEFAULT '{}'::jsonb NOT NULL,
    saturday_activities jsonb DEFAULT '{}'::jsonb NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: training_schedules_horses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.training_schedules_horses (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    training_schedule_id bigint NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: training_schedules_horses_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.training_schedules_horses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: training_schedules_horses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.training_schedules_horses_id_seq OWNED BY public.training_schedules_horses.id;


--
-- Name: training_schedules_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.training_schedules_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: training_schedules_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.training_schedules_id_seq OWNED BY public.training_schedules.id;


--
-- Name: user_activities; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_activities (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    activities jsonb DEFAULT '{}'::jsonb,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: user_activities_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.user_activities_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_activities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.user_activities_id_seq OWNED BY public.user_activities.id;


--
-- Name: user_push_subscriptions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_push_subscriptions (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    user_agent character varying,
    auth_key character varying,
    endpoint character varying,
    p256dh_key character varying,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: user_push_subscriptions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.user_push_subscriptions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_push_subscriptions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.user_push_subscriptions_id_seq OWNED BY public.user_push_subscriptions.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    slug character varying,
    username character varying NOT NULL,
    public_id character varying(12),
    status public.user_status DEFAULT 'pending'::public.user_status NOT NULL,
    discourse_id integer,
    email character varying DEFAULT ''::character varying NOT NULL,
    name character varying NOT NULL,
    admin boolean DEFAULT false NOT NULL,
    developer boolean DEFAULT false NOT NULL,
    discarded_at timestamp with time zone,
    sign_in_count integer DEFAULT 0 NOT NULL,
    current_sign_in_at timestamp with time zone,
    current_sign_in_ip character varying,
    unconfirmed_email character varying,
    remember_created_at timestamp with time zone,
    failed_attempts integer DEFAULT 0 NOT NULL,
    last_sign_in_at timestamp with time zone,
    last_sign_in_ip character varying,
    locked_at timestamp with time zone,
    confirmation_sent_at timestamp with time zone,
    confirmation_token character varying,
    confirmed_at timestamp with time zone,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: COLUMN users.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.users.status IS 'pending, active, deleted, banned';


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: weather_forecasts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.weather_forecasts (
    id bigint NOT NULL,
    surface_id bigint NOT NULL,
    date date NOT NULL,
    condition public.track_condition,
    rain_chance integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: COLUMN weather_forecasts.condition; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.weather_forecasts.condition IS 'fast, good, slow, wet';


--
-- Name: weather_forecasts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.weather_forecasts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: weather_forecasts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.weather_forecasts_id_seq OWNED BY public.weather_forecasts.id;


--
-- Name: workout_activities; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.workout_activities (
    id bigint NOT NULL,
    workout_id bigint NOT NULL,
    activity public.workout_activity_types NOT NULL,
    distance integer DEFAULT 0 NOT NULL,
    activity_index integer DEFAULT 1 NOT NULL,
    time_in_seconds integer,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: COLUMN workout_activities.activity; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workout_activities.activity IS 'walk, jog, canter, gallop, breeze';


--
-- Name: workout_activities_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.workout_activities_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: workout_activities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.workout_activities_id_seq OWNED BY public.workout_activities.id;


--
-- Name: workout_comments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.workout_comments (
    id bigint NOT NULL,
    comment_i18n_key character varying,
    stat public.workout_stat_types NOT NULL,
    stat_value integer,
    placeholders character varying,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: workout_comments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.workout_comments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: workout_comments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.workout_comments_id_seq OWNED BY public.workout_comments.id;


--
-- Name: workout_stats; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.workout_stats (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    activity public.workout_activity_types NOT NULL,
    best_time_in_seconds numeric(6,3) DEFAULT 0.0 NOT NULL,
    best_date date NOT NULL,
    recent_time_in_seconds numeric(6,3) DEFAULT 0.0 NOT NULL,
    recent_date date NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


--
-- Name: COLUMN workout_stats.activity; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workout_stats.activity IS 'walk, jog, canter, gallop, breeze';


--
-- Name: workout_stats_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.workout_stats_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: workout_stats_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.workout_stats_id_seq OWNED BY public.workout_stats.id;


--
-- Name: workouts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.workouts (
    id bigint NOT NULL,
    horse_id bigint NOT NULL,
    jockey_id bigint NOT NULL,
    date date NOT NULL,
    racetrack_id bigint NOT NULL,
    surface_id bigint NOT NULL,
    location_id bigint NOT NULL,
    condition public.track_condition NOT NULL,
    equipment integer DEFAULT 0 NOT NULL,
    comment_id bigint NOT NULL,
    effort integer DEFAULT 0 NOT NULL,
    confidence integer DEFAULT 0 NOT NULL,
    time_in_seconds integer,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    auto boolean DEFAULT false NOT NULL,
    special_event boolean DEFAULT false NOT NULL
);


--
-- Name: COLUMN workouts.condition; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workouts.condition IS 'fast, good, slow, wet';


--
-- Name: workouts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.workouts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: workouts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.workouts_id_seq OWNED BY public.workouts.id;


--
-- Name: activity_points id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.activity_points ALTER COLUMN id SET DEFAULT nextval('public.activity_points_id_seq'::regclass);


--
-- Name: auction_bids id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auction_bids ALTER COLUMN id SET DEFAULT nextval('public.auction_bids_id_seq'::regclass);


--
-- Name: auction_consignment_configs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auction_consignment_configs ALTER COLUMN id SET DEFAULT nextval('public.auction_consignment_configs_id_seq'::regclass);


--
-- Name: auction_horses id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auction_horses ALTER COLUMN id SET DEFAULT nextval('public.auction_horses_id_seq'::regclass);


--
-- Name: auctions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auctions ALTER COLUMN id SET DEFAULT nextval('public.auctions_id_seq'::regclass);


--
-- Name: breeders_cup_nominations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_cup_nominations ALTER COLUMN id SET DEFAULT nextval('public.breeders_cup_nominations_id_seq'::regclass);


--
-- Name: breeders_cup_potential_entries id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_cup_potential_entries ALTER COLUMN id SET DEFAULT nextval('public.breeders_cup_potential_entries_id_seq'::regclass);


--
-- Name: breeders_series_nominations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_series_nominations ALTER COLUMN id SET DEFAULT nextval('public.breeders_series_nominations_id_seq'::regclass);


--
-- Name: breeders_series_potential_entries id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_series_potential_entries ALTER COLUMN id SET DEFAULT nextval('public.breeders_series_potential_entries_id_seq'::regclass);


--
-- Name: breeding_slots id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeding_slots ALTER COLUMN id SET DEFAULT nextval('public.breeding_slots_id_seq'::regclass);


--
-- Name: breeding_stats id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeding_stats ALTER COLUMN id SET DEFAULT nextval('public.breeding_stats_id_seq'::regclass);


--
-- Name: breedings id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breedings ALTER COLUMN id SET DEFAULT nextval('public.breedings_id_seq'::regclass);


--
-- Name: broodmare_shipments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.broodmare_shipments ALTER COLUMN id SET DEFAULT nextval('public.broodmare_shipments_id_seq'::regclass);


--
-- Name: budget_transactions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.budget_transactions ALTER COLUMN id SET DEFAULT nextval('public.budget_transactions_id_seq'::regclass);


--
-- Name: claims id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.claims ALTER COLUMN id SET DEFAULT nextval('public.claims_id_seq'::regclass);


--
-- Name: eclipse_award_contenders id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eclipse_award_contenders ALTER COLUMN id SET DEFAULT nextval('public.eclipse_award_contenders_id_seq'::regclass);


--
-- Name: eclipse_award_votes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eclipse_award_votes ALTER COLUMN id SET DEFAULT nextval('public.eclipse_award_votes_id_seq'::regclass);


--
-- Name: eclipse_awards id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eclipse_awards ALTER COLUMN id SET DEFAULT nextval('public.eclipse_awards_id_seq'::regclass);


--
-- Name: famous_stud_nominations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.famous_stud_nominations ALTER COLUMN id SET DEFAULT nextval('public.famous_stud_nominations_id_seq'::regclass);


--
-- Name: famous_stud_votes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.famous_stud_votes ALTER COLUMN id SET DEFAULT nextval('public.famous_stud_votes_id_seq'::regclass);


--
-- Name: famous_studs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.famous_studs ALTER COLUMN id SET DEFAULT nextval('public.famous_studs_id_seq'::regclass);


--
-- Name: friendly_id_slugs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.friendly_id_slugs ALTER COLUMN id SET DEFAULT nextval('public.friendly_id_slugs_id_seq'::regclass);


--
-- Name: future_events id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.future_events ALTER COLUMN id SET DEFAULT nextval('public.future_events_id_seq'::regclass);


--
-- Name: future_race_entries id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.future_race_entries ALTER COLUMN id SET DEFAULT nextval('public.future_race_entries_id_seq'::regclass);


--
-- Name: game_activity_points id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.game_activity_points ALTER COLUMN id SET DEFAULT nextval('public.game_activity_points_id_seq'::regclass);


--
-- Name: game_alerts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.game_alerts ALTER COLUMN id SET DEFAULT nextval('public.game_alerts_id_seq'::regclass);


--
-- Name: historical_injuries id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.historical_injuries ALTER COLUMN id SET DEFAULT nextval('public.historical_injuries_id_seq'::regclass);


--
-- Name: horse_appearances id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_appearances ALTER COLUMN id SET DEFAULT nextval('public.horse_appearances_id_seq'::regclass);


--
-- Name: horse_attributes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_attributes ALTER COLUMN id SET DEFAULT nextval('public.horse_attributes_id_seq'::regclass);


--
-- Name: horse_comments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_comments ALTER COLUMN id SET DEFAULT nextval('public.horse_comments_id_seq'::regclass);


--
-- Name: horse_events id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_events ALTER COLUMN id SET DEFAULT nextval('public.horse_events_id_seq'::regclass);


--
-- Name: horse_genetics id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_genetics ALTER COLUMN id SET DEFAULT nextval('public.horse_genetics_id_seq'::regclass);


--
-- Name: horse_jockey_relationships id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_jockey_relationships ALTER COLUMN id SET DEFAULT nextval('public.horse_jockey_relationships_id_seq'::regclass);


--
-- Name: horse_sales id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_sales ALTER COLUMN id SET DEFAULT nextval('public.horse_sales_id_seq'::regclass);


--
-- Name: horses id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horses ALTER COLUMN id SET DEFAULT nextval('public.horses_id_seq'::regclass);


--
-- Name: injuries id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.injuries ALTER COLUMN id SET DEFAULT nextval('public.injuries_id_seq'::regclass);


--
-- Name: job_stats id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.job_stats ALTER COLUMN id SET DEFAULT nextval('public.job_stats_id_seq'::regclass);


--
-- Name: jockeys id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jockeys ALTER COLUMN id SET DEFAULT nextval('public.jockeys_id_seq'::regclass);


--
-- Name: jump_trials id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jump_trials ALTER COLUMN id SET DEFAULT nextval('public.jump_trials_id_seq'::regclass);


--
-- Name: lease_offers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lease_offers ALTER COLUMN id SET DEFAULT nextval('public.lease_offers_id_seq'::regclass);


--
-- Name: lease_termination_requests id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lease_termination_requests ALTER COLUMN id SET DEFAULT nextval('public.lease_termination_requests_id_seq'::regclass);


--
-- Name: leases id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leases ALTER COLUMN id SET DEFAULT nextval('public.leases_id_seq'::regclass);


--
-- Name: locations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.locations ALTER COLUMN id SET DEFAULT nextval('public.locations_id_seq'::regclass);


--
-- Name: notifications id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notifications ALTER COLUMN id SET DEFAULT nextval('public.notifications_id_seq'::regclass);


--
-- Name: pg_search_documents id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pg_search_documents ALTER COLUMN id SET DEFAULT nextval('public.pg_search_documents_id_seq'::regclass);


--
-- Name: race_entries id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_entries ALTER COLUMN id SET DEFAULT nextval('public.race_entries_id_seq'::regclass);


--
-- Name: race_odds id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_odds ALTER COLUMN id SET DEFAULT nextval('public.race_odds_id_seq'::regclass);


--
-- Name: race_options id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_options ALTER COLUMN id SET DEFAULT nextval('public.race_options_id_seq'::regclass);


--
-- Name: race_result_horses id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_result_horses ALTER COLUMN id SET DEFAULT nextval('public.race_result_horses_id_seq'::regclass);


--
-- Name: race_results id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_results ALTER COLUMN id SET DEFAULT nextval('public.race_results_id_seq'::regclass);


--
-- Name: race_schedules id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_schedules ALTER COLUMN id SET DEFAULT nextval('public.race_schedules_id_seq'::regclass);


--
-- Name: race_series id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_series ALTER COLUMN id SET DEFAULT nextval('public.race_series_id_seq'::regclass);


--
-- Name: race_series_winners id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_series_winners ALTER COLUMN id SET DEFAULT nextval('public.race_series_winners_id_seq'::regclass);


--
-- Name: racehorse_metadata id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.racehorse_metadata ALTER COLUMN id SET DEFAULT nextval('public.racehorse_metadata_id_seq'::regclass);


--
-- Name: racehorse_shipments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.racehorse_shipments ALTER COLUMN id SET DEFAULT nextval('public.racehorse_shipments_id_seq'::regclass);


--
-- Name: racetracks id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.racetracks ALTER COLUMN id SET DEFAULT nextval('public.racetracks_id_seq'::regclass);


--
-- Name: racing_stats id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.racing_stats ALTER COLUMN id SET DEFAULT nextval('public.racing_stats_id_seq'::regclass);


--
-- Name: sale_offers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sale_offers ALTER COLUMN id SET DEFAULT nextval('public.sale_offers_id_seq'::regclass);


--
-- Name: sessions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sessions ALTER COLUMN id SET DEFAULT nextval('public.sessions_id_seq'::regclass);


--
-- Name: settings id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.settings ALTER COLUMN id SET DEFAULT nextval('public.settings_id_seq'::regclass);


--
-- Name: shipment_routes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipment_routes ALTER COLUMN id SET DEFAULT nextval('public.shipment_routes_id_seq'::regclass);


--
-- Name: stable_notes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stable_notes ALTER COLUMN id SET DEFAULT nextval('public.stable_notes_id_seq'::regclass);


--
-- Name: stables id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stables ALTER COLUMN id SET DEFAULT nextval('public.stables_id_seq'::regclass);


--
-- Name: stallion_options id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stallion_options ALTER COLUMN id SET DEFAULT nextval('public.stallion_options_id_seq'::regclass);


--
-- Name: stud_breeders_cup_nominations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stud_breeders_cup_nominations ALTER COLUMN id SET DEFAULT nextval('public.stud_breeders_cup_nominations_id_seq'::regclass);


--
-- Name: supplemental_breeders_cup_nominations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplemental_breeders_cup_nominations ALTER COLUMN id SET DEFAULT nextval('public.supplemental_breeders_cup_nominations_id_seq'::regclass);


--
-- Name: track_season_info id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.track_season_info ALTER COLUMN id SET DEFAULT nextval('public.track_season_info_id_seq'::regclass);


--
-- Name: track_surfaces id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.track_surfaces ALTER COLUMN id SET DEFAULT nextval('public.track_surfaces_id_seq'::regclass);


--
-- Name: training_schedules id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.training_schedules ALTER COLUMN id SET DEFAULT nextval('public.training_schedules_id_seq'::regclass);


--
-- Name: training_schedules_horses id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.training_schedules_horses ALTER COLUMN id SET DEFAULT nextval('public.training_schedules_horses_id_seq'::regclass);


--
-- Name: user_activities id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_activities ALTER COLUMN id SET DEFAULT nextval('public.user_activities_id_seq'::regclass);


--
-- Name: user_push_subscriptions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_push_subscriptions ALTER COLUMN id SET DEFAULT nextval('public.user_push_subscriptions_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: weather_forecasts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.weather_forecasts ALTER COLUMN id SET DEFAULT nextval('public.weather_forecasts_id_seq'::regclass);


--
-- Name: workout_activities id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workout_activities ALTER COLUMN id SET DEFAULT nextval('public.workout_activities_id_seq'::regclass);


--
-- Name: workout_comments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workout_comments ALTER COLUMN id SET DEFAULT nextval('public.workout_comments_id_seq'::regclass);


--
-- Name: workout_stats id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workout_stats ALTER COLUMN id SET DEFAULT nextval('public.workout_stats_id_seq'::regclass);


--
-- Name: workouts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workouts ALTER COLUMN id SET DEFAULT nextval('public.workouts_id_seq'::regclass);


--
-- Name: active_storage_attachments active_storage_attachments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_attachments
    ADD CONSTRAINT active_storage_attachments_pkey PRIMARY KEY (id);


--
-- Name: active_storage_blobs active_storage_blobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_blobs
    ADD CONSTRAINT active_storage_blobs_pkey PRIMARY KEY (id);


--
-- Name: active_storage_variant_records active_storage_variant_records_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_variant_records
    ADD CONSTRAINT active_storage_variant_records_pkey PRIMARY KEY (id);


--
-- Name: activity_points activity_points_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.activity_points
    ADD CONSTRAINT activity_points_pkey PRIMARY KEY (id);


--
-- Name: ar_internal_metadata ar_internal_metadata_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ar_internal_metadata
    ADD CONSTRAINT ar_internal_metadata_pkey PRIMARY KEY (key);


--
-- Name: auction_bids auction_bids_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auction_bids
    ADD CONSTRAINT auction_bids_pkey PRIMARY KEY (id);


--
-- Name: auction_consignment_configs auction_consignment_configs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auction_consignment_configs
    ADD CONSTRAINT auction_consignment_configs_pkey PRIMARY KEY (id);


--
-- Name: auction_horses auction_horses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auction_horses
    ADD CONSTRAINT auction_horses_pkey PRIMARY KEY (id);


--
-- Name: auctions auctions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auctions
    ADD CONSTRAINT auctions_pkey PRIMARY KEY (id);


--
-- Name: boardings boardings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.boardings
    ADD CONSTRAINT boardings_pkey PRIMARY KEY (id);


--
-- Name: breeders_cup_nominations breeders_cup_nominations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_cup_nominations
    ADD CONSTRAINT breeders_cup_nominations_pkey PRIMARY KEY (id);


--
-- Name: breeders_cup_potential_entries breeders_cup_potential_entries_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_cup_potential_entries
    ADD CONSTRAINT breeders_cup_potential_entries_pkey PRIMARY KEY (id);


--
-- Name: breeders_series_nominations breeders_series_nominations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_series_nominations
    ADD CONSTRAINT breeders_series_nominations_pkey PRIMARY KEY (id);


--
-- Name: breeders_series_potential_entries breeders_series_potential_entries_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_series_potential_entries
    ADD CONSTRAINT breeders_series_potential_entries_pkey PRIMARY KEY (id);


--
-- Name: breeding_slots breeding_slots_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeding_slots
    ADD CONSTRAINT breeding_slots_pkey PRIMARY KEY (id);


--
-- Name: breeding_stats breeding_stats_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeding_stats
    ADD CONSTRAINT breeding_stats_pkey PRIMARY KEY (id);


--
-- Name: breedings breedings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breedings
    ADD CONSTRAINT breedings_pkey PRIMARY KEY (id);


--
-- Name: broodmare_shipments broodmare_shipments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.broodmare_shipments
    ADD CONSTRAINT broodmare_shipments_pkey PRIMARY KEY (id);


--
-- Name: budget_transactions budget_transactions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.budget_transactions
    ADD CONSTRAINT budget_transactions_pkey PRIMARY KEY (id);


--
-- Name: claims claims_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.claims
    ADD CONSTRAINT claims_pkey PRIMARY KEY (id);


--
-- Name: eclipse_award_contenders eclipse_award_contenders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eclipse_award_contenders
    ADD CONSTRAINT eclipse_award_contenders_pkey PRIMARY KEY (id);


--
-- Name: eclipse_award_votes eclipse_award_votes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eclipse_award_votes
    ADD CONSTRAINT eclipse_award_votes_pkey PRIMARY KEY (id);


--
-- Name: eclipse_awards eclipse_awards_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eclipse_awards
    ADD CONSTRAINT eclipse_awards_pkey PRIMARY KEY (id);


--
-- Name: famous_stud_nominations famous_stud_nominations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.famous_stud_nominations
    ADD CONSTRAINT famous_stud_nominations_pkey PRIMARY KEY (id);


--
-- Name: famous_stud_votes famous_stud_votes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.famous_stud_votes
    ADD CONSTRAINT famous_stud_votes_pkey PRIMARY KEY (id);


--
-- Name: famous_studs famous_studs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.famous_studs
    ADD CONSTRAINT famous_studs_pkey PRIMARY KEY (id);


--
-- Name: friendly_id_slugs friendly_id_slugs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.friendly_id_slugs
    ADD CONSTRAINT friendly_id_slugs_pkey PRIMARY KEY (id);


--
-- Name: future_events future_events_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.future_events
    ADD CONSTRAINT future_events_pkey PRIMARY KEY (id);


--
-- Name: future_race_entries future_race_entries_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.future_race_entries
    ADD CONSTRAINT future_race_entries_pkey PRIMARY KEY (id);


--
-- Name: game_activity_points game_activity_points_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.game_activity_points
    ADD CONSTRAINT game_activity_points_pkey PRIMARY KEY (id);


--
-- Name: game_alerts game_alerts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.game_alerts
    ADD CONSTRAINT game_alerts_pkey PRIMARY KEY (id);


--
-- Name: good_job_batches good_job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.good_job_batches
    ADD CONSTRAINT good_job_batches_pkey PRIMARY KEY (id);


--
-- Name: good_job_concurrency_claims good_job_concurrency_claims_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.good_job_concurrency_claims
    ADD CONSTRAINT good_job_concurrency_claims_pkey PRIMARY KEY (id);


--
-- Name: good_job_executions good_job_executions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.good_job_executions
    ADD CONSTRAINT good_job_executions_pkey PRIMARY KEY (id);


--
-- Name: good_job_processes good_job_processes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.good_job_processes
    ADD CONSTRAINT good_job_processes_pkey PRIMARY KEY (id);


--
-- Name: good_job_settings good_job_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.good_job_settings
    ADD CONSTRAINT good_job_settings_pkey PRIMARY KEY (id);


--
-- Name: good_jobs good_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.good_jobs
    ADD CONSTRAINT good_jobs_pkey PRIMARY KEY (id);


--
-- Name: historical_injuries historical_injuries_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.historical_injuries
    ADD CONSTRAINT historical_injuries_pkey PRIMARY KEY (id);


--
-- Name: horse_appearances horse_appearances_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_appearances
    ADD CONSTRAINT horse_appearances_pkey PRIMARY KEY (id);


--
-- Name: horse_attributes horse_attributes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_attributes
    ADD CONSTRAINT horse_attributes_pkey PRIMARY KEY (id);


--
-- Name: horse_comments horse_comments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_comments
    ADD CONSTRAINT horse_comments_pkey PRIMARY KEY (id);


--
-- Name: horse_events horse_events_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_events
    ADD CONSTRAINT horse_events_pkey PRIMARY KEY (id);


--
-- Name: horse_genetics horse_genetics_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_genetics
    ADD CONSTRAINT horse_genetics_pkey PRIMARY KEY (id);


--
-- Name: horse_jockey_relationships horse_jockey_relationships_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_jockey_relationships
    ADD CONSTRAINT horse_jockey_relationships_pkey PRIMARY KEY (id);


--
-- Name: horse_sales horse_sales_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_sales
    ADD CONSTRAINT horse_sales_pkey PRIMARY KEY (id);


--
-- Name: horses horses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horses
    ADD CONSTRAINT horses_pkey PRIMARY KEY (id);


--
-- Name: injuries injuries_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.injuries
    ADD CONSTRAINT injuries_pkey PRIMARY KEY (id);


--
-- Name: job_stats job_stats_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.job_stats
    ADD CONSTRAINT job_stats_pkey PRIMARY KEY (id);


--
-- Name: jockeys jockeys_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jockeys
    ADD CONSTRAINT jockeys_pkey PRIMARY KEY (id);


--
-- Name: jump_trials jump_trials_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jump_trials
    ADD CONSTRAINT jump_trials_pkey PRIMARY KEY (id);


--
-- Name: lease_offers lease_offers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lease_offers
    ADD CONSTRAINT lease_offers_pkey PRIMARY KEY (id);


--
-- Name: lease_termination_requests lease_termination_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lease_termination_requests
    ADD CONSTRAINT lease_termination_requests_pkey PRIMARY KEY (id);


--
-- Name: leases leases_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leases
    ADD CONSTRAINT leases_pkey PRIMARY KEY (id);


--
-- Name: locations locations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.locations
    ADD CONSTRAINT locations_pkey PRIMARY KEY (id);


--
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (id);


--
-- Name: pg_search_documents pg_search_documents_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pg_search_documents
    ADD CONSTRAINT pg_search_documents_pkey PRIMARY KEY (id);


--
-- Name: race_entries race_entries_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_entries
    ADD CONSTRAINT race_entries_pkey PRIMARY KEY (id);


--
-- Name: race_odds race_odds_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_odds
    ADD CONSTRAINT race_odds_pkey PRIMARY KEY (id);


--
-- Name: race_options race_options_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_options
    ADD CONSTRAINT race_options_pkey PRIMARY KEY (id);


--
-- Name: race_result_horses race_result_horses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_result_horses
    ADD CONSTRAINT race_result_horses_pkey PRIMARY KEY (id);


--
-- Name: race_results race_results_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_results
    ADD CONSTRAINT race_results_pkey PRIMARY KEY (id);


--
-- Name: race_schedules race_schedules_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_schedules
    ADD CONSTRAINT race_schedules_pkey PRIMARY KEY (id);


--
-- Name: race_series race_series_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_series
    ADD CONSTRAINT race_series_pkey PRIMARY KEY (id);


--
-- Name: race_series_winners race_series_winners_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_series_winners
    ADD CONSTRAINT race_series_winners_pkey PRIMARY KEY (id);


--
-- Name: racehorse_metadata racehorse_metadata_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.racehorse_metadata
    ADD CONSTRAINT racehorse_metadata_pkey PRIMARY KEY (id);


--
-- Name: racehorse_shipments racehorse_shipments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.racehorse_shipments
    ADD CONSTRAINT racehorse_shipments_pkey PRIMARY KEY (id);


--
-- Name: racetracks racetracks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.racetracks
    ADD CONSTRAINT racetracks_pkey PRIMARY KEY (id);


--
-- Name: racing_stats racing_stats_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.racing_stats
    ADD CONSTRAINT racing_stats_pkey PRIMARY KEY (id);


--
-- Name: sale_offers sale_offers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sale_offers
    ADD CONSTRAINT sale_offers_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: settings settings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.settings
    ADD CONSTRAINT settings_pkey PRIMARY KEY (id);


--
-- Name: shipment_routes shipment_routes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipment_routes
    ADD CONSTRAINT shipment_routes_pkey PRIMARY KEY (id);


--
-- Name: stable_notes stable_notes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stable_notes
    ADD CONSTRAINT stable_notes_pkey PRIMARY KEY (id);


--
-- Name: stables stables_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stables
    ADD CONSTRAINT stables_pkey PRIMARY KEY (id);


--
-- Name: stallion_options stallion_options_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stallion_options
    ADD CONSTRAINT stallion_options_pkey PRIMARY KEY (id);


--
-- Name: stud_breeders_cup_nominations stud_breeders_cup_nominations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stud_breeders_cup_nominations
    ADD CONSTRAINT stud_breeders_cup_nominations_pkey PRIMARY KEY (id);


--
-- Name: supplemental_breeders_cup_nominations supplemental_breeders_cup_nominations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplemental_breeders_cup_nominations
    ADD CONSTRAINT supplemental_breeders_cup_nominations_pkey PRIMARY KEY (id);


--
-- Name: track_season_info track_season_info_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.track_season_info
    ADD CONSTRAINT track_season_info_pkey PRIMARY KEY (id);


--
-- Name: track_surfaces track_surfaces_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.track_surfaces
    ADD CONSTRAINT track_surfaces_pkey PRIMARY KEY (id);


--
-- Name: training_schedules_horses training_schedules_horses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.training_schedules_horses
    ADD CONSTRAINT training_schedules_horses_pkey PRIMARY KEY (id);


--
-- Name: training_schedules training_schedules_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.training_schedules
    ADD CONSTRAINT training_schedules_pkey PRIMARY KEY (id);


--
-- Name: user_activities user_activities_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_activities
    ADD CONSTRAINT user_activities_pkey PRIMARY KEY (id);


--
-- Name: user_push_subscriptions user_push_subscriptions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_push_subscriptions
    ADD CONSTRAINT user_push_subscriptions_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: weather_forecasts weather_forecasts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.weather_forecasts
    ADD CONSTRAINT weather_forecasts_pkey PRIMARY KEY (id);


--
-- Name: workout_activities workout_activities_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workout_activities
    ADD CONSTRAINT workout_activities_pkey PRIMARY KEY (id);


--
-- Name: workout_comments workout_comments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workout_comments
    ADD CONSTRAINT workout_comments_pkey PRIMARY KEY (id);


--
-- Name: workout_stats workout_stats_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workout_stats
    ADD CONSTRAINT workout_stats_pkey PRIMARY KEY (id);


--
-- Name: workouts workouts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workouts
    ADD CONSTRAINT workouts_pkey PRIMARY KEY (id);


--
-- Name: idx_breedings_denied_stud_mare_year; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_breedings_denied_stud_mare_year ON public.breedings USING btree (stud_id, year, mare_id) WHERE (status = 'denied'::public.breeding_statuses);


--
-- Name: idx_on_allowance_wins_01479dea35; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_allowance_wins_01479dea35 ON public.breeders_series_2yo_fillies_dirt_qualifiers USING btree (allowance_wins);


--
-- Name: idx_on_allowance_wins_15a9825669; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_allowance_wins_15a9825669 ON public.breeders_series_4yo_mares_dirt_qualifiers USING btree (allowance_wins);


--
-- Name: idx_on_allowance_wins_1da02d1708; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_allowance_wins_1da02d1708 ON public.breeders_cup_filly_mare_sprint_qualifiers USING btree (allowance_wins);


--
-- Name: idx_on_allowance_wins_5066640cae; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_allowance_wins_5066640cae ON public.breeders_series_steeplechase_qualifiers USING btree (allowance_wins);


--
-- Name: idx_on_allowance_wins_6958126666; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_allowance_wins_6958126666 ON public.breeders_cup_juvenile_turf_fillies_qualifiers USING btree (allowance_wins);


--
-- Name: idx_on_allowance_wins_7fb8bb470f; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_allowance_wins_7fb8bb470f ON public.breeders_cup_filly_mare_turf_qualifiers USING btree (allowance_wins);


--
-- Name: idx_on_allowance_wins_8d662409bb; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_allowance_wins_8d662409bb ON public.breeders_series_steeplechase_fillies_qualifiers USING btree (allowance_wins);


--
-- Name: idx_on_allowance_wins_c2226437e5; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_allowance_wins_c2226437e5 ON public.breeders_series_4yo_mares_turf_qualifiers USING btree (allowance_wins);


--
-- Name: idx_on_allowance_wins_de83206749; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_allowance_wins_de83206749 ON public.breeders_series_3yo_fillies_turf_qualifiers USING btree (allowance_wins);


--
-- Name: idx_on_allowance_wins_e3d463a019; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_allowance_wins_e3d463a019 ON public.breeders_series_3yo_fillies_dirt_qualifiers USING btree (allowance_wins);


--
-- Name: idx_on_allowance_wins_eae2332575; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_allowance_wins_eae2332575 ON public.breeders_cup_juvenile_fillies_qualifiers USING btree (allowance_wins);


--
-- Name: idx_on_allowance_wins_fb35a643e9; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_allowance_wins_fb35a643e9 ON public.breeders_cup_sc_distaff_endurance_qualifiers USING btree (allowance_wins);


--
-- Name: idx_on_allowance_wins_ff848b4097; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_allowance_wins_ff848b4097 ON public.breeders_series_2yo_fillies_turf_qualifiers USING btree (allowance_wins);


--
-- Name: idx_on_awardable_type_awardable_id_year_5127159ebc; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_awardable_type_awardable_id_year_5127159ebc ON public.eclipse_award_contenders USING btree (awardable_type, awardable_id, year);


--
-- Name: idx_on_awardable_type_awardable_id_year_e897327595; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_awardable_type_awardable_id_year_e897327595 ON public.eclipse_awards USING btree (awardable_type, awardable_id, year);


--
-- Name: idx_on_awardable_type_category_awardable_id_year_d5bae98abc; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_on_awardable_type_category_awardable_id_year_d5bae98abc ON public.eclipse_award_contenders USING btree (awardable_type, category, awardable_id, year);


--
-- Name: idx_on_first_race_id_second_race_id_third_race_id_8fa7a43bf7; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_first_race_id_second_race_id_third_race_id_8fa7a43bf7 ON public.race_series USING btree (first_race_id, second_race_id, third_race_id);


--
-- Name: idx_on_horse_id_7ef0f30f1f; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_on_horse_id_7ef0f30f1f ON public.breeders_series_steeplechase_fillies_qualifiers USING btree (horse_id);


--
-- Name: idx_on_horse_id_a722cf4d93; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_on_horse_id_a722cf4d93 ON public.breeders_cup_juvenile_turf_fillies_qualifiers USING btree (horse_id);


--
-- Name: idx_on_horse_id_first_jockey_id_second_jockey_id_th_b7c0ac41cd; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_on_horse_id_first_jockey_id_second_jockey_id_th_b7c0ac41cd ON public.race_options USING btree (horse_id, first_jockey_id, second_jockey_id, third_jockey_id);


--
-- Name: idx_on_horse_id_first_race_id_ccde27d4eb; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_on_horse_id_first_race_id_ccde27d4eb ON public.breeders_series_potential_entries USING btree (horse_id, first_race_id);


--
-- Name: idx_on_horse_id_race_id_949895b079; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_horse_id_race_id_949895b079 ON public.supplemental_breeders_cup_nominations USING btree (horse_id, race_id);


--
-- Name: idx_on_horse_id_race_id_first_jockey_id_second_jock_9ae70b2f44; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_on_horse_id_race_id_first_jockey_id_second_jock_9ae70b2f44 ON public.race_entries USING btree (horse_id, race_id, first_jockey_id, second_jockey_id, third_jockey_id);


--
-- Name: idx_on_nominated_77d0ced509; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_nominated_77d0ced509 ON public.breeders_cup_juvenile_turf_fillies_qualifiers USING btree (nominated);


--
-- Name: idx_on_nominated_fcdcc60603; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_nominated_fcdcc60603 ON public.breeders_cup_sc_distaff_endurance_qualifiers USING btree (nominated);


--
-- Name: idx_on_points_2934513348; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_points_2934513348 ON public.breeders_series_steeplechase_fillies_qualifiers USING btree (points);


--
-- Name: idx_on_stable_id_series_type_year_8e8c9eec73; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_on_stable_id_series_type_year_8e8c9eec73 ON public.breeders_series_nominations USING btree (stable_id, series_type, year);


--
-- Name: idx_on_stakes_seconds_0ec6025c16; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_seconds_0ec6025c16 ON public.breeders_series_4yo_mares_dirt_qualifiers USING btree (stakes_seconds);


--
-- Name: idx_on_stakes_seconds_174056d3df; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_seconds_174056d3df ON public.breeders_cup_filly_mare_turf_qualifiers USING btree (stakes_seconds);


--
-- Name: idx_on_stakes_seconds_2f68d4b2a7; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_seconds_2f68d4b2a7 ON public.breeders_series_2yo_fillies_dirt_qualifiers USING btree (stakes_seconds);


--
-- Name: idx_on_stakes_seconds_34046d50e5; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_seconds_34046d50e5 ON public.breeders_series_steeplechase_fillies_qualifiers USING btree (stakes_seconds);


--
-- Name: idx_on_stakes_seconds_44d12aa8c4; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_seconds_44d12aa8c4 ON public.breeders_series_2yo_fillies_turf_qualifiers USING btree (stakes_seconds);


--
-- Name: idx_on_stakes_seconds_4ff9d665e1; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_seconds_4ff9d665e1 ON public.breeders_cup_filly_mare_sprint_qualifiers USING btree (stakes_seconds);


--
-- Name: idx_on_stakes_seconds_6299b20d76; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_seconds_6299b20d76 ON public.breeders_series_3yo_fillies_turf_qualifiers USING btree (stakes_seconds);


--
-- Name: idx_on_stakes_seconds_9cb5baa0c6; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_seconds_9cb5baa0c6 ON public.breeders_series_4yo_mares_turf_qualifiers USING btree (stakes_seconds);


--
-- Name: idx_on_stakes_seconds_a7fdb3416e; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_seconds_a7fdb3416e ON public.breeders_cup_sc_distaff_endurance_qualifiers USING btree (stakes_seconds);


--
-- Name: idx_on_stakes_seconds_baa304970e; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_seconds_baa304970e ON public.breeders_cup_juvenile_fillies_qualifiers USING btree (stakes_seconds);


--
-- Name: idx_on_stakes_seconds_c6dedeb196; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_seconds_c6dedeb196 ON public.breeders_series_steeplechase_qualifiers USING btree (stakes_seconds);


--
-- Name: idx_on_stakes_seconds_d59d9793ed; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_seconds_d59d9793ed ON public.breeders_series_3yo_fillies_dirt_qualifiers USING btree (stakes_seconds);


--
-- Name: idx_on_stakes_seconds_de1a16769d; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_seconds_de1a16769d ON public.breeders_cup_juvenile_turf_fillies_qualifiers USING btree (stakes_seconds);


--
-- Name: idx_on_stakes_thirds_06b1723b73; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_thirds_06b1723b73 ON public.breeders_cup_juvenile_fillies_qualifiers USING btree (stakes_thirds);


--
-- Name: idx_on_stakes_thirds_1c4b20c091; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_thirds_1c4b20c091 ON public.breeders_series_steeplechase_fillies_qualifiers USING btree (stakes_thirds);


--
-- Name: idx_on_stakes_thirds_3e561673d4; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_thirds_3e561673d4 ON public.breeders_cup_sc_distaff_endurance_qualifiers USING btree (stakes_thirds);


--
-- Name: idx_on_stakes_thirds_40aff126c3; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_thirds_40aff126c3 ON public.breeders_series_2yo_fillies_dirt_qualifiers USING btree (stakes_thirds);


--
-- Name: idx_on_stakes_thirds_4520661d16; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_thirds_4520661d16 ON public.breeders_cup_juvenile_turf_fillies_qualifiers USING btree (stakes_thirds);


--
-- Name: idx_on_stakes_thirds_4ee0222403; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_thirds_4ee0222403 ON public.breeders_series_2yo_fillies_turf_qualifiers USING btree (stakes_thirds);


--
-- Name: idx_on_stakes_thirds_600f84fe5d; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_thirds_600f84fe5d ON public.breeders_series_4yo_mares_dirt_qualifiers USING btree (stakes_thirds);


--
-- Name: idx_on_stakes_thirds_699277faa6; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_thirds_699277faa6 ON public.breeders_series_3yo_fillies_dirt_qualifiers USING btree (stakes_thirds);


--
-- Name: idx_on_stakes_thirds_747aae2a58; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_thirds_747aae2a58 ON public.breeders_series_3yo_fillies_turf_qualifiers USING btree (stakes_thirds);


--
-- Name: idx_on_stakes_thirds_c61aeef92d; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_thirds_c61aeef92d ON public.breeders_series_4yo_mares_turf_qualifiers USING btree (stakes_thirds);


--
-- Name: idx_on_stakes_thirds_fefe5194f9; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_thirds_fefe5194f9 ON public.breeders_cup_filly_mare_sprint_qualifiers USING btree (stakes_thirds);


--
-- Name: idx_on_stakes_wins_147dde5f62; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_wins_147dde5f62 ON public.breeders_cup_sc_distaff_endurance_qualifiers USING btree (stakes_wins);


--
-- Name: idx_on_stakes_wins_177682cbbf; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_wins_177682cbbf ON public.breeders_series_3yo_fillies_turf_qualifiers USING btree (stakes_wins);


--
-- Name: idx_on_stakes_wins_3bc5e8c702; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_wins_3bc5e8c702 ON public.breeders_series_steeplechase_fillies_qualifiers USING btree (stakes_wins);


--
-- Name: idx_on_stakes_wins_65cceac31f; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_wins_65cceac31f ON public.breeders_series_3yo_fillies_dirt_qualifiers USING btree (stakes_wins);


--
-- Name: idx_on_stakes_wins_66d83b275b; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_wins_66d83b275b ON public.breeders_series_2yo_fillies_turf_qualifiers USING btree (stakes_wins);


--
-- Name: idx_on_stakes_wins_92826ef8fb; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_wins_92826ef8fb ON public.breeders_cup_juvenile_turf_fillies_qualifiers USING btree (stakes_wins);


--
-- Name: idx_on_stakes_wins_ce3640aaa0; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_stakes_wins_ce3640aaa0 ON public.breeders_series_2yo_fillies_dirt_qualifiers USING btree (stakes_wins);


--
-- Name: idx_on_starting_location_id_ending_location_id_4088f67c10; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_on_starting_location_id_ending_location_id_4088f67c10 ON public.shipment_routes USING btree (starting_location_id, ending_location_id);


--
-- Name: idx_on_voter_id_subject_id_subject_type_907cae0f85; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_on_voter_id_subject_id_subject_type_907cae0f85 ON public.famous_stud_votes USING btree (voter_id, subject_id, subject_type);


--
-- Name: index_active_storage_attachments_on_blob_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_active_storage_attachments_on_blob_id ON public.active_storage_attachments USING btree (blob_id);


--
-- Name: index_active_storage_attachments_uniqueness; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_active_storage_attachments_uniqueness ON public.active_storage_attachments USING btree (record_type, record_id, name, blob_id);


--
-- Name: index_active_storage_blobs_on_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_active_storage_blobs_on_key ON public.active_storage_blobs USING btree (key);


--
-- Name: index_active_storage_variant_records_uniqueness; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_active_storage_variant_records_uniqueness ON public.active_storage_variant_records USING btree (blob_id, variation_digest);


--
-- Name: index_activity_points_on_activity_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_activity_points_on_activity_type ON public.activity_points USING btree (activity_type);


--
-- Name: index_activity_points_on_budget_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_activity_points_on_budget_id ON public.activity_points USING btree (budget_id);


--
-- Name: index_activity_points_on_legacy_stable_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_activity_points_on_legacy_stable_id ON public.activity_points USING btree (legacy_stable_id);


--
-- Name: index_activity_points_on_stable_id_and_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_activity_points_on_stable_id_and_created_at ON public.activity_points USING btree (stable_id, created_at);


--
-- Name: index_annual_race_records_on_horse_id_and_year; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_annual_race_records_on_horse_id_and_year ON public.annual_race_records USING btree (horse_id, year);


--
-- Name: index_auction_bids_on_auction_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_auction_bids_on_auction_id ON public.auction_bids USING btree (auction_id);


--
-- Name: index_auction_bids_on_bid_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_auction_bids_on_bid_at ON public.auction_bids USING btree (bid_at);


--
-- Name: index_auction_bids_on_bidder_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_auction_bids_on_bidder_id ON public.auction_bids USING btree (bidder_id);


--
-- Name: index_auction_bids_on_current_high_bid; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_auction_bids_on_current_high_bid ON public.auction_bids USING btree (current_high_bid);


--
-- Name: index_auction_bids_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_auction_bids_on_horse_id ON public.auction_bids USING btree (horse_id) WHERE (current_high_bid = true);


--
-- Name: index_auction_configs_on_horse_type; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_auction_configs_on_horse_type ON public.auction_consignment_configs USING btree (auction_id, lower((horse_type)::text), stakes_quality);


--
-- Name: index_auction_consignment_configs_on_auction_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_auction_consignment_configs_on_auction_id ON public.auction_consignment_configs USING btree (auction_id);


--
-- Name: index_auction_horses_on_auction_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_auction_horses_on_auction_id ON public.auction_horses USING btree (auction_id);


--
-- Name: index_auction_horses_on_buyer_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_auction_horses_on_buyer_id ON public.auction_horses USING btree (buyer_id);


--
-- Name: index_auction_horses_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_auction_horses_on_horse_id ON public.auction_horses USING btree (horse_id);


--
-- Name: index_auction_horses_on_seller_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_auction_horses_on_seller_id ON public.auction_horses USING btree (seller_id);


--
-- Name: index_auction_horses_on_slug; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_auction_horses_on_slug ON public.auction_horses USING btree (slug);


--
-- Name: index_auction_horses_on_sold_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_auction_horses_on_sold_at ON public.auction_horses USING btree (sold_at);


--
-- Name: index_auctions_on_auctioneer_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_auctions_on_auctioneer_id ON public.auctions USING btree (auctioneer_id);


--
-- Name: index_auctions_on_end_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_auctions_on_end_time ON public.auctions USING btree (end_time);


--
-- Name: index_auctions_on_slug; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_auctions_on_slug ON public.auctions USING btree (slug);


--
-- Name: index_auctions_on_start_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_auctions_on_start_time ON public.auctions USING btree (start_time);


--
-- Name: index_auctions_on_title; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_auctions_on_title ON public.auctions USING btree (lower((title)::text));


--
-- Name: index_boardings_on_end_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_boardings_on_end_date ON public.boardings USING btree (end_date);


--
-- Name: index_boardings_on_horse_id_and_location_id_and_start_date; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_boardings_on_horse_id_and_location_id_and_start_date ON public.boardings USING btree (horse_id, location_id, start_date);


--
-- Name: index_boardings_on_location_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_boardings_on_location_id ON public.boardings USING btree (location_id);


--
-- Name: index_boardings_on_start_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_boardings_on_start_date ON public.boardings USING btree (start_date);


--
-- Name: index_breeders_cup_classic_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_classic_qualifiers_on_allowance_wins ON public.breeders_cup_classic_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_cup_classic_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_classic_qualifiers_on_horse_id ON public.breeders_cup_classic_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_cup_classic_qualifiers_on_nominated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_classic_qualifiers_on_nominated ON public.breeders_cup_classic_qualifiers USING btree (nominated);


--
-- Name: index_breeders_cup_classic_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_classic_qualifiers_on_points ON public.breeders_cup_classic_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_classic_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_classic_qualifiers_on_stakes_seconds ON public.breeders_cup_classic_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_cup_classic_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_classic_qualifiers_on_stakes_thirds ON public.breeders_cup_classic_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_cup_classic_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_classic_qualifiers_on_stakes_wins ON public.breeders_cup_classic_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_cup_dirt_mile_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_dirt_mile_qualifiers_on_allowance_wins ON public.breeders_cup_dirt_mile_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_cup_dirt_mile_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_dirt_mile_qualifiers_on_horse_id ON public.breeders_cup_dirt_mile_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_cup_dirt_mile_qualifiers_on_nominated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_dirt_mile_qualifiers_on_nominated ON public.breeders_cup_dirt_mile_qualifiers USING btree (nominated);


--
-- Name: index_breeders_cup_dirt_mile_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_dirt_mile_qualifiers_on_points ON public.breeders_cup_dirt_mile_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_dirt_mile_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_dirt_mile_qualifiers_on_stakes_seconds ON public.breeders_cup_dirt_mile_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_cup_dirt_mile_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_dirt_mile_qualifiers_on_stakes_thirds ON public.breeders_cup_dirt_mile_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_cup_dirt_mile_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_dirt_mile_qualifiers_on_stakes_wins ON public.breeders_cup_dirt_mile_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_cup_distaff_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_distaff_qualifiers_on_allowance_wins ON public.breeders_cup_distaff_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_cup_distaff_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_distaff_qualifiers_on_horse_id ON public.breeders_cup_distaff_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_cup_distaff_qualifiers_on_nominated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_distaff_qualifiers_on_nominated ON public.breeders_cup_distaff_qualifiers USING btree (nominated);


--
-- Name: index_breeders_cup_distaff_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_distaff_qualifiers_on_points ON public.breeders_cup_distaff_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_distaff_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_distaff_qualifiers_on_stakes_seconds ON public.breeders_cup_distaff_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_cup_distaff_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_distaff_qualifiers_on_stakes_thirds ON public.breeders_cup_distaff_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_cup_distaff_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_distaff_qualifiers_on_stakes_wins ON public.breeders_cup_distaff_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_cup_filly_mare_sprint_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_filly_mare_sprint_qualifiers_on_horse_id ON public.breeders_cup_filly_mare_sprint_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_cup_filly_mare_sprint_qualifiers_on_nominated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_filly_mare_sprint_qualifiers_on_nominated ON public.breeders_cup_filly_mare_sprint_qualifiers USING btree (nominated);


--
-- Name: index_breeders_cup_filly_mare_sprint_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_filly_mare_sprint_qualifiers_on_points ON public.breeders_cup_filly_mare_sprint_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_filly_mare_sprint_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_filly_mare_sprint_qualifiers_on_stakes_wins ON public.breeders_cup_filly_mare_sprint_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_cup_filly_mare_turf_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_filly_mare_turf_qualifiers_on_horse_id ON public.breeders_cup_filly_mare_turf_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_cup_filly_mare_turf_qualifiers_on_nominated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_filly_mare_turf_qualifiers_on_nominated ON public.breeders_cup_filly_mare_turf_qualifiers USING btree (nominated);


--
-- Name: index_breeders_cup_filly_mare_turf_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_filly_mare_turf_qualifiers_on_points ON public.breeders_cup_filly_mare_turf_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_filly_mare_turf_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_filly_mare_turf_qualifiers_on_stakes_thirds ON public.breeders_cup_filly_mare_turf_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_cup_filly_mare_turf_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_filly_mare_turf_qualifiers_on_stakes_wins ON public.breeders_cup_filly_mare_turf_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_cup_juvenile_fillies_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_juvenile_fillies_qualifiers_on_horse_id ON public.breeders_cup_juvenile_fillies_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_cup_juvenile_fillies_qualifiers_on_nominated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_juvenile_fillies_qualifiers_on_nominated ON public.breeders_cup_juvenile_fillies_qualifiers USING btree (nominated);


--
-- Name: index_breeders_cup_juvenile_fillies_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_juvenile_fillies_qualifiers_on_points ON public.breeders_cup_juvenile_fillies_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_juvenile_fillies_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_juvenile_fillies_qualifiers_on_stakes_wins ON public.breeders_cup_juvenile_fillies_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_cup_juvenile_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_juvenile_qualifiers_on_allowance_wins ON public.breeders_cup_juvenile_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_cup_juvenile_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_juvenile_qualifiers_on_horse_id ON public.breeders_cup_juvenile_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_cup_juvenile_qualifiers_on_nominated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_juvenile_qualifiers_on_nominated ON public.breeders_cup_juvenile_qualifiers USING btree (nominated);


--
-- Name: index_breeders_cup_juvenile_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_juvenile_qualifiers_on_points ON public.breeders_cup_juvenile_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_juvenile_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_juvenile_qualifiers_on_stakes_seconds ON public.breeders_cup_juvenile_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_cup_juvenile_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_juvenile_qualifiers_on_stakes_thirds ON public.breeders_cup_juvenile_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_cup_juvenile_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_juvenile_qualifiers_on_stakes_wins ON public.breeders_cup_juvenile_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_cup_juvenile_turf_fillies_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_juvenile_turf_fillies_qualifiers_on_points ON public.breeders_cup_juvenile_turf_fillies_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_juvenile_turf_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_juvenile_turf_qualifiers_on_allowance_wins ON public.breeders_cup_juvenile_turf_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_cup_juvenile_turf_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_juvenile_turf_qualifiers_on_horse_id ON public.breeders_cup_juvenile_turf_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_cup_juvenile_turf_qualifiers_on_nominated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_juvenile_turf_qualifiers_on_nominated ON public.breeders_cup_juvenile_turf_qualifiers USING btree (nominated);


--
-- Name: index_breeders_cup_juvenile_turf_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_juvenile_turf_qualifiers_on_points ON public.breeders_cup_juvenile_turf_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_juvenile_turf_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_juvenile_turf_qualifiers_on_stakes_seconds ON public.breeders_cup_juvenile_turf_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_cup_juvenile_turf_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_juvenile_turf_qualifiers_on_stakes_thirds ON public.breeders_cup_juvenile_turf_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_cup_juvenile_turf_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_juvenile_turf_qualifiers_on_stakes_wins ON public.breeders_cup_juvenile_turf_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_cup_mile_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_mile_qualifiers_on_allowance_wins ON public.breeders_cup_mile_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_cup_mile_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_mile_qualifiers_on_horse_id ON public.breeders_cup_mile_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_cup_mile_qualifiers_on_nominated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_mile_qualifiers_on_nominated ON public.breeders_cup_mile_qualifiers USING btree (nominated);


--
-- Name: index_breeders_cup_mile_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_mile_qualifiers_on_points ON public.breeders_cup_mile_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_mile_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_mile_qualifiers_on_stakes_seconds ON public.breeders_cup_mile_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_cup_mile_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_mile_qualifiers_on_stakes_thirds ON public.breeders_cup_mile_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_cup_mile_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_mile_qualifiers_on_stakes_wins ON public.breeders_cup_mile_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_cup_nominations_on_effective_year; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_nominations_on_effective_year ON public.breeders_cup_nominations USING btree (effective_year);


--
-- Name: index_breeders_cup_nominations_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_nominations_on_horse_id ON public.breeders_cup_nominations USING btree (horse_id);


--
-- Name: index_breeders_cup_potential_entries_on_horse_id_and_race_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_potential_entries_on_horse_id_and_race_id ON public.breeders_cup_potential_entries USING btree (horse_id, race_id);


--
-- Name: index_breeders_cup_potential_entries_on_race_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_potential_entries_on_race_id ON public.breeders_cup_potential_entries USING btree (race_id);


--
-- Name: index_breeders_cup_potential_entries_on_rank; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_potential_entries_on_rank ON public.breeders_cup_potential_entries USING btree (rank);


--
-- Name: index_breeders_cup_potential_entries_on_stable_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_potential_entries_on_stable_id ON public.breeders_cup_potential_entries USING btree (stable_id);


--
-- Name: index_breeders_cup_sc_classic_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_classic_qualifiers_on_allowance_wins ON public.breeders_cup_sc_classic_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_cup_sc_classic_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_sc_classic_qualifiers_on_horse_id ON public.breeders_cup_sc_classic_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_cup_sc_classic_qualifiers_on_nominated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_classic_qualifiers_on_nominated ON public.breeders_cup_sc_classic_qualifiers USING btree (nominated);


--
-- Name: index_breeders_cup_sc_classic_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_classic_qualifiers_on_points ON public.breeders_cup_sc_classic_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_sc_classic_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_classic_qualifiers_on_stakes_seconds ON public.breeders_cup_sc_classic_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_cup_sc_classic_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_classic_qualifiers_on_stakes_thirds ON public.breeders_cup_sc_classic_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_cup_sc_classic_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_classic_qualifiers_on_stakes_wins ON public.breeders_cup_sc_classic_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_cup_sc_distaff_endurance_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_sc_distaff_endurance_qualifiers_on_horse_id ON public.breeders_cup_sc_distaff_endurance_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_cup_sc_distaff_endurance_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_distaff_endurance_qualifiers_on_points ON public.breeders_cup_sc_distaff_endurance_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_sc_distaff_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_distaff_qualifiers_on_allowance_wins ON public.breeders_cup_sc_distaff_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_cup_sc_distaff_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_sc_distaff_qualifiers_on_horse_id ON public.breeders_cup_sc_distaff_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_cup_sc_distaff_qualifiers_on_nominated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_distaff_qualifiers_on_nominated ON public.breeders_cup_sc_distaff_qualifiers USING btree (nominated);


--
-- Name: index_breeders_cup_sc_distaff_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_distaff_qualifiers_on_points ON public.breeders_cup_sc_distaff_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_sc_distaff_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_distaff_qualifiers_on_stakes_seconds ON public.breeders_cup_sc_distaff_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_cup_sc_distaff_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_distaff_qualifiers_on_stakes_thirds ON public.breeders_cup_sc_distaff_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_cup_sc_distaff_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_distaff_qualifiers_on_stakes_wins ON public.breeders_cup_sc_distaff_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_cup_sc_endurance_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_endurance_qualifiers_on_allowance_wins ON public.breeders_cup_sc_endurance_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_cup_sc_endurance_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_sc_endurance_qualifiers_on_horse_id ON public.breeders_cup_sc_endurance_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_cup_sc_endurance_qualifiers_on_nominated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_endurance_qualifiers_on_nominated ON public.breeders_cup_sc_endurance_qualifiers USING btree (nominated);


--
-- Name: index_breeders_cup_sc_endurance_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_endurance_qualifiers_on_points ON public.breeders_cup_sc_endurance_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_sc_endurance_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_endurance_qualifiers_on_stakes_seconds ON public.breeders_cup_sc_endurance_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_cup_sc_endurance_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_endurance_qualifiers_on_stakes_thirds ON public.breeders_cup_sc_endurance_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_cup_sc_endurance_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_endurance_qualifiers_on_stakes_wins ON public.breeders_cup_sc_endurance_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_cup_sc_sprint_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_sprint_qualifiers_on_allowance_wins ON public.breeders_cup_sc_sprint_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_cup_sc_sprint_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_sc_sprint_qualifiers_on_horse_id ON public.breeders_cup_sc_sprint_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_cup_sc_sprint_qualifiers_on_nominated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_sprint_qualifiers_on_nominated ON public.breeders_cup_sc_sprint_qualifiers USING btree (nominated);


--
-- Name: index_breeders_cup_sc_sprint_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_sprint_qualifiers_on_points ON public.breeders_cup_sc_sprint_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_sc_sprint_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_sprint_qualifiers_on_stakes_seconds ON public.breeders_cup_sc_sprint_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_cup_sc_sprint_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_sprint_qualifiers_on_stakes_thirds ON public.breeders_cup_sc_sprint_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_cup_sc_sprint_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sc_sprint_qualifiers_on_stakes_wins ON public.breeders_cup_sc_sprint_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_cup_sprint_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sprint_qualifiers_on_allowance_wins ON public.breeders_cup_sprint_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_cup_sprint_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_sprint_qualifiers_on_horse_id ON public.breeders_cup_sprint_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_cup_sprint_qualifiers_on_nominated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sprint_qualifiers_on_nominated ON public.breeders_cup_sprint_qualifiers USING btree (nominated);


--
-- Name: index_breeders_cup_sprint_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sprint_qualifiers_on_points ON public.breeders_cup_sprint_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_sprint_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sprint_qualifiers_on_stakes_seconds ON public.breeders_cup_sprint_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_cup_sprint_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sprint_qualifiers_on_stakes_thirds ON public.breeders_cup_sprint_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_cup_sprint_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_sprint_qualifiers_on_stakes_wins ON public.breeders_cup_sprint_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_cup_turf_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_turf_qualifiers_on_allowance_wins ON public.breeders_cup_turf_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_cup_turf_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_turf_qualifiers_on_horse_id ON public.breeders_cup_turf_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_cup_turf_qualifiers_on_nominated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_turf_qualifiers_on_nominated ON public.breeders_cup_turf_qualifiers USING btree (nominated);


--
-- Name: index_breeders_cup_turf_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_turf_qualifiers_on_points ON public.breeders_cup_turf_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_turf_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_turf_qualifiers_on_stakes_seconds ON public.breeders_cup_turf_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_cup_turf_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_turf_qualifiers_on_stakes_thirds ON public.breeders_cup_turf_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_cup_turf_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_turf_qualifiers_on_stakes_wins ON public.breeders_cup_turf_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_cup_turf_sprint_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_turf_sprint_qualifiers_on_allowance_wins ON public.breeders_cup_turf_sprint_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_cup_turf_sprint_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_cup_turf_sprint_qualifiers_on_horse_id ON public.breeders_cup_turf_sprint_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_cup_turf_sprint_qualifiers_on_nominated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_turf_sprint_qualifiers_on_nominated ON public.breeders_cup_turf_sprint_qualifiers USING btree (nominated);


--
-- Name: index_breeders_cup_turf_sprint_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_turf_sprint_qualifiers_on_points ON public.breeders_cup_turf_sprint_qualifiers USING btree (points);


--
-- Name: index_breeders_cup_turf_sprint_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_turf_sprint_qualifiers_on_stakes_seconds ON public.breeders_cup_turf_sprint_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_cup_turf_sprint_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_turf_sprint_qualifiers_on_stakes_thirds ON public.breeders_cup_turf_sprint_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_cup_turf_sprint_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_cup_turf_sprint_qualifiers_on_stakes_wins ON public.breeders_cup_turf_sprint_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_series_2yo_dirt_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_2yo_dirt_qualifiers_on_allowance_wins ON public.breeders_series_2yo_dirt_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_series_2yo_dirt_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_series_2yo_dirt_qualifiers_on_horse_id ON public.breeders_series_2yo_dirt_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_series_2yo_dirt_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_2yo_dirt_qualifiers_on_points ON public.breeders_series_2yo_dirt_qualifiers USING btree (points);


--
-- Name: index_breeders_series_2yo_dirt_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_2yo_dirt_qualifiers_on_stakes_seconds ON public.breeders_series_2yo_dirt_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_series_2yo_dirt_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_2yo_dirt_qualifiers_on_stakes_thirds ON public.breeders_series_2yo_dirt_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_series_2yo_dirt_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_2yo_dirt_qualifiers_on_stakes_wins ON public.breeders_series_2yo_dirt_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_series_2yo_fillies_dirt_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_series_2yo_fillies_dirt_qualifiers_on_horse_id ON public.breeders_series_2yo_fillies_dirt_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_series_2yo_fillies_dirt_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_2yo_fillies_dirt_qualifiers_on_points ON public.breeders_series_2yo_fillies_dirt_qualifiers USING btree (points);


--
-- Name: index_breeders_series_2yo_fillies_turf_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_series_2yo_fillies_turf_qualifiers_on_horse_id ON public.breeders_series_2yo_fillies_turf_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_series_2yo_fillies_turf_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_2yo_fillies_turf_qualifiers_on_points ON public.breeders_series_2yo_fillies_turf_qualifiers USING btree (points);


--
-- Name: index_breeders_series_2yo_turf_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_2yo_turf_qualifiers_on_allowance_wins ON public.breeders_series_2yo_turf_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_series_2yo_turf_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_series_2yo_turf_qualifiers_on_horse_id ON public.breeders_series_2yo_turf_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_series_2yo_turf_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_2yo_turf_qualifiers_on_points ON public.breeders_series_2yo_turf_qualifiers USING btree (points);


--
-- Name: index_breeders_series_2yo_turf_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_2yo_turf_qualifiers_on_stakes_seconds ON public.breeders_series_2yo_turf_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_series_2yo_turf_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_2yo_turf_qualifiers_on_stakes_thirds ON public.breeders_series_2yo_turf_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_series_2yo_turf_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_2yo_turf_qualifiers_on_stakes_wins ON public.breeders_series_2yo_turf_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_series_3yo_dirt_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_3yo_dirt_qualifiers_on_allowance_wins ON public.breeders_series_3yo_dirt_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_series_3yo_dirt_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_series_3yo_dirt_qualifiers_on_horse_id ON public.breeders_series_3yo_dirt_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_series_3yo_dirt_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_3yo_dirt_qualifiers_on_points ON public.breeders_series_3yo_dirt_qualifiers USING btree (points);


--
-- Name: index_breeders_series_3yo_dirt_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_3yo_dirt_qualifiers_on_stakes_seconds ON public.breeders_series_3yo_dirt_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_series_3yo_dirt_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_3yo_dirt_qualifiers_on_stakes_thirds ON public.breeders_series_3yo_dirt_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_series_3yo_dirt_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_3yo_dirt_qualifiers_on_stakes_wins ON public.breeders_series_3yo_dirt_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_series_3yo_fillies_dirt_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_series_3yo_fillies_dirt_qualifiers_on_horse_id ON public.breeders_series_3yo_fillies_dirt_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_series_3yo_fillies_dirt_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_3yo_fillies_dirt_qualifiers_on_points ON public.breeders_series_3yo_fillies_dirt_qualifiers USING btree (points);


--
-- Name: index_breeders_series_3yo_fillies_turf_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_series_3yo_fillies_turf_qualifiers_on_horse_id ON public.breeders_series_3yo_fillies_turf_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_series_3yo_fillies_turf_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_3yo_fillies_turf_qualifiers_on_points ON public.breeders_series_3yo_fillies_turf_qualifiers USING btree (points);


--
-- Name: index_breeders_series_3yo_turf_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_3yo_turf_qualifiers_on_allowance_wins ON public.breeders_series_3yo_turf_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_series_3yo_turf_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_series_3yo_turf_qualifiers_on_horse_id ON public.breeders_series_3yo_turf_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_series_3yo_turf_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_3yo_turf_qualifiers_on_points ON public.breeders_series_3yo_turf_qualifiers USING btree (points);


--
-- Name: index_breeders_series_3yo_turf_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_3yo_turf_qualifiers_on_stakes_seconds ON public.breeders_series_3yo_turf_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_series_3yo_turf_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_3yo_turf_qualifiers_on_stakes_thirds ON public.breeders_series_3yo_turf_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_series_3yo_turf_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_3yo_turf_qualifiers_on_stakes_wins ON public.breeders_series_3yo_turf_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_series_4yo_dirt_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_4yo_dirt_qualifiers_on_allowance_wins ON public.breeders_series_4yo_dirt_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_series_4yo_dirt_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_series_4yo_dirt_qualifiers_on_horse_id ON public.breeders_series_4yo_dirt_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_series_4yo_dirt_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_4yo_dirt_qualifiers_on_points ON public.breeders_series_4yo_dirt_qualifiers USING btree (points);


--
-- Name: index_breeders_series_4yo_dirt_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_4yo_dirt_qualifiers_on_stakes_seconds ON public.breeders_series_4yo_dirt_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_series_4yo_dirt_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_4yo_dirt_qualifiers_on_stakes_thirds ON public.breeders_series_4yo_dirt_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_series_4yo_dirt_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_4yo_dirt_qualifiers_on_stakes_wins ON public.breeders_series_4yo_dirt_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_series_4yo_mares_dirt_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_series_4yo_mares_dirt_qualifiers_on_horse_id ON public.breeders_series_4yo_mares_dirt_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_series_4yo_mares_dirt_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_4yo_mares_dirt_qualifiers_on_points ON public.breeders_series_4yo_mares_dirt_qualifiers USING btree (points);


--
-- Name: index_breeders_series_4yo_mares_dirt_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_4yo_mares_dirt_qualifiers_on_stakes_wins ON public.breeders_series_4yo_mares_dirt_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_series_4yo_mares_turf_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_series_4yo_mares_turf_qualifiers_on_horse_id ON public.breeders_series_4yo_mares_turf_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_series_4yo_mares_turf_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_4yo_mares_turf_qualifiers_on_points ON public.breeders_series_4yo_mares_turf_qualifiers USING btree (points);


--
-- Name: index_breeders_series_4yo_mares_turf_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_4yo_mares_turf_qualifiers_on_stakes_wins ON public.breeders_series_4yo_mares_turf_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_series_4yo_turf_qualifiers_on_allowance_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_4yo_turf_qualifiers_on_allowance_wins ON public.breeders_series_4yo_turf_qualifiers USING btree (allowance_wins);


--
-- Name: index_breeders_series_4yo_turf_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_series_4yo_turf_qualifiers_on_horse_id ON public.breeders_series_4yo_turf_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_series_4yo_turf_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_4yo_turf_qualifiers_on_points ON public.breeders_series_4yo_turf_qualifiers USING btree (points);


--
-- Name: index_breeders_series_4yo_turf_qualifiers_on_stakes_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_4yo_turf_qualifiers_on_stakes_seconds ON public.breeders_series_4yo_turf_qualifiers USING btree (stakes_seconds);


--
-- Name: index_breeders_series_4yo_turf_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_4yo_turf_qualifiers_on_stakes_thirds ON public.breeders_series_4yo_turf_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_series_4yo_turf_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_4yo_turf_qualifiers_on_stakes_wins ON public.breeders_series_4yo_turf_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeders_series_nominations_on_series_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_nominations_on_series_type ON public.breeders_series_nominations USING btree (series_type);


--
-- Name: index_breeders_series_nominations_on_year; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_nominations_on_year ON public.breeders_series_nominations USING btree (year);


--
-- Name: index_breeders_series_potential_entries_on_first_race_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_potential_entries_on_first_race_id ON public.breeders_series_potential_entries USING btree (first_race_id);


--
-- Name: index_breeders_series_potential_entries_on_rank; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_potential_entries_on_rank ON public.breeders_series_potential_entries USING btree (rank);


--
-- Name: index_breeders_series_potential_entries_on_second_race_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_potential_entries_on_second_race_id ON public.breeders_series_potential_entries USING btree (second_race_id);


--
-- Name: index_breeders_series_potential_entries_on_series_and_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_series_potential_entries_on_series_and_horse_id ON public.breeders_series_potential_entries USING btree (series, horse_id);


--
-- Name: index_breeders_series_potential_entries_on_stable_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_potential_entries_on_stable_id ON public.breeders_series_potential_entries USING btree (stable_id);


--
-- Name: index_breeders_series_potential_entries_on_third_race_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_potential_entries_on_third_race_id ON public.breeders_series_potential_entries USING btree (third_race_id);


--
-- Name: index_breeders_series_steeplechase_qualifiers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeders_series_steeplechase_qualifiers_on_horse_id ON public.breeders_series_steeplechase_qualifiers USING btree (horse_id);


--
-- Name: index_breeders_series_steeplechase_qualifiers_on_points; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_steeplechase_qualifiers_on_points ON public.breeders_series_steeplechase_qualifiers USING btree (points);


--
-- Name: index_breeders_series_steeplechase_qualifiers_on_stakes_thirds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_steeplechase_qualifiers_on_stakes_thirds ON public.breeders_series_steeplechase_qualifiers USING btree (stakes_thirds);


--
-- Name: index_breeders_series_steeplechase_qualifiers_on_stakes_wins; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeders_series_steeplechase_qualifiers_on_stakes_wins ON public.breeders_series_steeplechase_qualifiers USING btree (stakes_wins);


--
-- Name: index_breeding_slots_on_end_day; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeding_slots_on_end_day ON public.breeding_slots USING btree (end_day);


--
-- Name: index_breeding_slots_on_month_and_start_day_and_end_day; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeding_slots_on_month_and_start_day_and_end_day ON public.breeding_slots USING btree (month, start_day, end_day);


--
-- Name: index_breeding_slots_on_start_day; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeding_slots_on_start_day ON public.breeding_slots USING btree (start_day);


--
-- Name: index_breeding_stats_on_dosage; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breeding_stats_on_dosage ON public.breeding_stats USING btree (dosage);


--
-- Name: index_breeding_stats_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breeding_stats_on_horse_id ON public.breeding_stats USING btree (horse_id);


--
-- Name: index_breedings_on_auto; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breedings_on_auto ON public.breedings USING btree (auto);


--
-- Name: index_breedings_on_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breedings_on_date ON public.breedings USING btree (date);


--
-- Name: index_breedings_on_due_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breedings_on_due_date ON public.breedings USING btree (due_date);


--
-- Name: index_breedings_on_event; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breedings_on_event ON public.breedings USING btree (event);


--
-- Name: index_breedings_on_first_foal_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breedings_on_first_foal_id ON public.breedings USING btree (first_foal_id);


--
-- Name: index_breedings_on_mare_id_and_stud_id_and_year; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breedings_on_mare_id_and_stud_id_and_year ON public.breedings USING btree (mare_id, stud_id, year) WHERE ((open_booking IS FALSE) AND (status <> 'denied'::public.breeding_statuses));


--
-- Name: index_breedings_on_open_booking; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breedings_on_open_booking ON public.breedings USING btree (open_booking);


--
-- Name: index_breedings_on_second_foal_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breedings_on_second_foal_id ON public.breedings USING btree (second_foal_id);


--
-- Name: index_breedings_on_slot_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breedings_on_slot_id ON public.breedings USING btree (slot_id);


--
-- Name: index_breedings_on_stable_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breedings_on_stable_id ON public.breedings USING btree (stable_id);


--
-- Name: index_breedings_on_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breedings_on_status ON public.breedings USING btree (status);


--
-- Name: index_breedings_on_stud_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breedings_on_stud_id ON public.breedings USING btree (stud_id);


--
-- Name: index_breedings_on_stud_id_and_year_and_mare_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_breedings_on_stud_id_and_year_and_mare_id ON public.breedings USING btree (stud_id, year, mare_id) WHERE ((status <> 'denied'::public.breeding_statuses) AND (mare_id IS NOT NULL));


--
-- Name: index_breedings_on_year; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_breedings_on_year ON public.breedings USING btree (year);


--
-- Name: index_broodmare_foal_records_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_broodmare_foal_records_on_horse_id ON public.broodmare_foal_records USING btree (horse_id);


--
-- Name: index_broodmare_shipments_on_arrival_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_broodmare_shipments_on_arrival_date ON public.broodmare_shipments USING btree (arrival_date);


--
-- Name: index_broodmare_shipments_on_ending_farm_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_broodmare_shipments_on_ending_farm_id ON public.broodmare_shipments USING btree (ending_farm_id);


--
-- Name: index_broodmare_shipments_on_horse_id_and_departure_date; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_broodmare_shipments_on_horse_id_and_departure_date ON public.broodmare_shipments USING btree (horse_id, departure_date);


--
-- Name: index_broodmare_shipments_on_mode; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_broodmare_shipments_on_mode ON public.broodmare_shipments USING btree (mode);


--
-- Name: index_broodmare_shipments_on_scheduled; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_broodmare_shipments_on_scheduled ON public.broodmare_shipments USING btree (scheduled);


--
-- Name: index_broodmare_shipments_on_starting_farm_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_broodmare_shipments_on_starting_farm_id ON public.broodmare_shipments USING btree (starting_farm_id);


--
-- Name: index_budget_transactions_on_activity_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_budget_transactions_on_activity_type ON public.budget_transactions USING btree (activity_type);


--
-- Name: index_budget_transactions_on_description; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_budget_transactions_on_description ON public.budget_transactions USING btree (description);


--
-- Name: index_budget_transactions_on_legacy_budget_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_budget_transactions_on_legacy_budget_id ON public.budget_transactions USING btree (legacy_budget_id);


--
-- Name: index_budget_transactions_on_legacy_stable_id_and_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_budget_transactions_on_legacy_stable_id_and_created_at ON public.budget_transactions USING btree (legacy_stable_id, created_at);


--
-- Name: index_budget_transactions_on_stable_id_and_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_budget_transactions_on_stable_id_and_created_at ON public.budget_transactions USING btree (stable_id, created_at);


--
-- Name: index_claims_on_claimer_id_and_race_date; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_claims_on_claimer_id_and_race_date ON public.claims USING btree (claimer_id, race_date);


--
-- Name: index_claims_on_entry_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_claims_on_entry_id ON public.claims USING btree (entry_id);


--
-- Name: index_claims_on_owner_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_claims_on_owner_id ON public.claims USING btree (owner_id);


--
-- Name: index_claims_on_race_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_claims_on_race_date ON public.claims USING btree (race_date);


--
-- Name: index_eclipse_award_contenders_on_tie_breaker; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_eclipse_award_contenders_on_tie_breaker ON public.eclipse_award_contenders USING btree (tie_breaker);


--
-- Name: index_eclipse_award_contenders_on_voting_ends_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_eclipse_award_contenders_on_voting_ends_at ON public.eclipse_award_contenders USING btree (voting_ends_at);


--
-- Name: index_eclipse_award_contenders_on_voting_starts_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_eclipse_award_contenders_on_voting_starts_at ON public.eclipse_award_contenders USING btree (voting_starts_at);


--
-- Name: index_eclipse_award_contenders_on_year_and_category; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_eclipse_award_contenders_on_year_and_category ON public.eclipse_award_contenders USING btree (year, category);


--
-- Name: index_eclipse_award_votes_on_category_and_year_and_voter_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_eclipse_award_votes_on_category_and_year_and_voter_id ON public.eclipse_award_votes USING btree (category, year, voter_id);


--
-- Name: index_eclipse_award_votes_on_contender_id_and_voter_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_eclipse_award_votes_on_contender_id_and_voter_id ON public.eclipse_award_votes USING btree (contender_id, voter_id);


--
-- Name: index_eclipse_award_votes_on_voter_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_eclipse_award_votes_on_voter_id ON public.eclipse_award_votes USING btree (voter_id);


--
-- Name: index_eclipse_awards_on_year_and_category_and_awardable_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_eclipse_awards_on_year_and_category_and_awardable_id ON public.eclipse_awards USING btree (year, category, awardable_id);


--
-- Name: index_famous_stud_nominations_on_dam_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_famous_stud_nominations_on_dam_id ON public.famous_stud_nominations USING btree (dam_id);


--
-- Name: index_famous_stud_nominations_on_dam_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_famous_stud_nominations_on_dam_name ON public.famous_stud_nominations USING btree (dam_name);


--
-- Name: index_famous_stud_nominations_on_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_famous_stud_nominations_on_name ON public.famous_stud_nominations USING btree (name);


--
-- Name: index_famous_stud_nominations_on_sire_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_famous_stud_nominations_on_sire_id ON public.famous_stud_nominations USING btree (sire_id);


--
-- Name: index_famous_stud_nominations_on_sire_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_famous_stud_nominations_on_sire_name ON public.famous_stud_nominations USING btree (sire_name);


--
-- Name: index_famous_stud_nominations_on_submitter_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_famous_stud_nominations_on_submitter_id ON public.famous_stud_nominations USING btree (submitter_id);


--
-- Name: index_famous_stud_votes_on_subject; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_famous_stud_votes_on_subject ON public.famous_stud_votes USING btree (subject_type, subject_id);


--
-- Name: index_famous_studs_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_famous_studs_on_horse_id ON public.famous_studs USING btree (horse_id);


--
-- Name: index_friendly_id_slugs_on_slug_and_sluggable_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_friendly_id_slugs_on_slug_and_sluggable_type ON public.friendly_id_slugs USING btree (slug, sluggable_type);


--
-- Name: index_friendly_id_slugs_on_slug_and_sluggable_type_and_scope; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_friendly_id_slugs_on_slug_and_sluggable_type_and_scope ON public.friendly_id_slugs USING btree (slug, sluggable_type, scope);


--
-- Name: index_friendly_id_slugs_on_sluggable_type_and_sluggable_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_friendly_id_slugs_on_sluggable_type_and_sluggable_id ON public.friendly_id_slugs USING btree (sluggable_type, sluggable_id);


--
-- Name: index_future_events_on_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_events_on_date ON public.future_events USING btree (date);


--
-- Name: index_future_events_on_event_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_events_on_event_type ON public.future_events USING btree (event_type);


--
-- Name: index_future_events_on_horse_id_and_event_type; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_future_events_on_horse_id_and_event_type ON public.future_events USING btree (horse_id, event_type);


--
-- Name: index_future_race_entries_on_auto_enter; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_race_entries_on_auto_enter ON public.future_race_entries USING btree (auto_enter);


--
-- Name: index_future_race_entries_on_auto_ship; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_race_entries_on_auto_ship ON public.future_race_entries USING btree (auto_ship);


--
-- Name: index_future_race_entries_on_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_race_entries_on_date ON public.future_race_entries USING btree (date);


--
-- Name: index_future_race_entries_on_entry_error; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_race_entries_on_entry_error ON public.future_race_entries USING btree (entry_error);


--
-- Name: index_future_race_entries_on_entry_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_race_entries_on_entry_status ON public.future_race_entries USING btree (entry_status);


--
-- Name: index_future_race_entries_on_equipment; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_race_entries_on_equipment ON public.future_race_entries USING btree (equipment);


--
-- Name: index_future_race_entries_on_first_jockey_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_race_entries_on_first_jockey_id ON public.future_race_entries USING btree (first_jockey_id);


--
-- Name: index_future_race_entries_on_horse_id_and_date; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_future_race_entries_on_horse_id_and_date ON public.future_race_entries USING btree (horse_id, date);


--
-- Name: index_future_race_entries_on_race_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_race_entries_on_race_id ON public.future_race_entries USING btree (race_id);


--
-- Name: index_future_race_entries_on_racing_style; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_race_entries_on_racing_style ON public.future_race_entries USING btree (racing_style);


--
-- Name: index_future_race_entries_on_second_jockey_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_race_entries_on_second_jockey_id ON public.future_race_entries USING btree (second_jockey_id);


--
-- Name: index_future_race_entries_on_ship_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_race_entries_on_ship_date ON public.future_race_entries USING btree (ship_date);


--
-- Name: index_future_race_entries_on_ship_mode; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_race_entries_on_ship_mode ON public.future_race_entries USING btree (ship_mode);


--
-- Name: index_future_race_entries_on_ship_only_if_horse_is_entered; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_race_entries_on_ship_only_if_horse_is_entered ON public.future_race_entries USING btree (ship_only_if_horse_is_entered);


--
-- Name: index_future_race_entries_on_ship_when_entries_open; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_race_entries_on_ship_when_entries_open ON public.future_race_entries USING btree (ship_when_entries_open);


--
-- Name: index_future_race_entries_on_ship_when_horse_is_entered; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_race_entries_on_ship_when_horse_is_entered ON public.future_race_entries USING btree (ship_when_horse_is_entered);


--
-- Name: index_future_race_entries_on_stable_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_race_entries_on_stable_id ON public.future_race_entries USING btree (stable_id);


--
-- Name: index_future_race_entries_on_third_jockey_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_future_race_entries_on_third_jockey_id ON public.future_race_entries USING btree (third_jockey_id);


--
-- Name: index_game_activity_points_on_activity_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_game_activity_points_on_activity_type ON public.game_activity_points USING btree (activity_type);


--
-- Name: index_game_alerts_on_display_to_newbies; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_game_alerts_on_display_to_newbies ON public.game_alerts USING btree (display_to_newbies);


--
-- Name: index_game_alerts_on_display_to_non_newbies; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_game_alerts_on_display_to_non_newbies ON public.game_alerts USING btree (display_to_non_newbies);


--
-- Name: index_game_alerts_on_end_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_game_alerts_on_end_time ON public.game_alerts USING btree (end_time);


--
-- Name: index_game_alerts_on_start_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_game_alerts_on_start_time ON public.game_alerts USING btree (start_time);


--
-- Name: index_good_job_batches_on_created_at_and_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_job_batches_on_created_at_and_id ON public.good_job_batches USING btree (created_at DESC, id DESC);


--
-- Name: index_good_job_batches_on_finished_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_job_batches_on_finished_at ON public.good_job_batches USING btree (finished_at) WHERE (finished_at IS NOT NULL);


--
-- Name: index_good_job_concurrency_claims_for_promotion; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_job_concurrency_claims_for_promotion ON public.good_job_concurrency_claims USING btree (key, state, created_at);


--
-- Name: index_good_job_concurrency_claims_on_job_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_job_concurrency_claims_on_job_id ON public.good_job_concurrency_claims USING btree (job_id);


--
-- Name: index_good_job_concurrency_claims_on_key_and_job_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_good_job_concurrency_claims_on_key_and_job_id ON public.good_job_concurrency_claims USING btree (key, job_id);


--
-- Name: index_good_job_concurrency_claims_on_locked_by_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_job_concurrency_claims_on_locked_by_id ON public.good_job_concurrency_claims USING btree (locked_by_id) WHERE (locked_by_id IS NOT NULL);


--
-- Name: index_good_job_executions_on_active_job_id_and_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_job_executions_on_active_job_id_and_created_at ON public.good_job_executions USING btree (active_job_id, created_at);


--
-- Name: index_good_job_executions_on_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_job_executions_on_created_at ON public.good_job_executions USING btree (created_at);


--
-- Name: index_good_job_executions_on_process_id_and_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_job_executions_on_process_id_and_created_at ON public.good_job_executions USING btree (process_id, created_at);


--
-- Name: index_good_job_executions_on_scheduled_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_job_executions_on_scheduled_at ON public.good_job_executions USING btree (scheduled_at);


--
-- Name: index_good_job_jobs_for_candidate_lookup; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_job_jobs_for_candidate_lookup ON public.good_jobs USING btree (priority, created_at) WHERE (finished_at IS NULL);


--
-- Name: index_good_job_settings_on_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_good_job_settings_on_key ON public.good_job_settings USING btree (key);


--
-- Name: index_good_jobs_dequeue_by_queue; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_dequeue_by_queue ON public.good_jobs USING btree (queue_name, priority, created_at) WHERE ((finished_at IS NULL) AND (locked_by_id IS NULL));


--
-- Name: index_good_jobs_dequeue_by_queue_scheduled_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_dequeue_by_queue_scheduled_at ON public.good_jobs USING btree (queue_name, priority, scheduled_at) WHERE ((finished_at IS NULL) AND (locked_by_id IS NULL));


--
-- Name: index_good_jobs_for_candidate_dequeue_unlocked; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_for_candidate_dequeue_unlocked ON public.good_jobs USING btree (priority, scheduled_at, id) WHERE ((finished_at IS NULL) AND (locked_by_id IS NULL));


--
-- Name: index_good_jobs_jobs_on_finished_at_only; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_jobs_on_finished_at_only ON public.good_jobs USING btree (finished_at) WHERE (finished_at IS NOT NULL);


--
-- Name: index_good_jobs_on_active_job_id_and_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_active_job_id_and_created_at ON public.good_jobs USING btree (active_job_id, created_at);


--
-- Name: index_good_jobs_on_batch_callback_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_batch_callback_id ON public.good_jobs USING btree (batch_callback_id) WHERE (batch_callback_id IS NOT NULL);


--
-- Name: index_good_jobs_on_batch_callback_id_unfinished; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_batch_callback_id_unfinished ON public.good_jobs USING btree (batch_callback_id) WHERE ((batch_callback_id IS NOT NULL) AND (finished_at IS NULL));


--
-- Name: index_good_jobs_on_batch_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_batch_id ON public.good_jobs USING btree (batch_id) WHERE (batch_id IS NOT NULL);


--
-- Name: index_good_jobs_on_batch_id_unfinished; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_batch_id_unfinished ON public.good_jobs USING btree (batch_id) WHERE ((batch_id IS NOT NULL) AND (finished_at IS NULL));


--
-- Name: index_good_jobs_on_concurrency_key_and_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_concurrency_key_and_created_at ON public.good_jobs USING btree (concurrency_key, created_at);


--
-- Name: index_good_jobs_on_concurrency_key_when_unfinished; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_concurrency_key_when_unfinished ON public.good_jobs USING btree (concurrency_key) WHERE (finished_at IS NULL);


--
-- Name: index_good_jobs_on_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_created_at ON public.good_jobs USING btree (created_at);


--
-- Name: index_good_jobs_on_cron_key_and_created_at_cond; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_cron_key_and_created_at_cond ON public.good_jobs USING btree (cron_key, created_at) WHERE (cron_key IS NOT NULL);


--
-- Name: index_good_jobs_on_cron_key_and_cron_at_cond; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_good_jobs_on_cron_key_and_cron_at_cond ON public.good_jobs USING btree (cron_key, cron_at DESC NULLS LAST) WHERE (cron_key IS NOT NULL);


--
-- Name: index_good_jobs_on_discarded; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_discarded ON public.good_jobs USING btree (finished_at DESC) WHERE ((finished_at IS NOT NULL) AND (error IS NOT NULL));


--
-- Name: index_good_jobs_on_discarded_job_class; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_discarded_job_class ON public.good_jobs USING btree (job_class, finished_at) WHERE ((finished_at IS NOT NULL) AND (error IS NOT NULL));


--
-- Name: index_good_jobs_on_job_class; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_job_class ON public.good_jobs USING btree (job_class);


--
-- Name: index_good_jobs_on_labels; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_labels ON public.good_jobs USING gin (labels) WHERE (labels IS NOT NULL);


--
-- Name: index_good_jobs_on_locked_by_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_locked_by_id ON public.good_jobs USING btree (locked_by_id) WHERE (locked_by_id IS NOT NULL);


--
-- Name: index_good_jobs_on_priority_scheduled_at_unfinished; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_priority_scheduled_at_unfinished ON public.good_jobs USING btree (priority, scheduled_at, id) WHERE (finished_at IS NULL);


--
-- Name: index_good_jobs_on_queue_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_queue_name ON public.good_jobs USING btree (queue_name);


--
-- Name: index_good_jobs_on_queue_name_priority_scheduled_at_unfinished; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_queue_name_priority_scheduled_at_unfinished ON public.good_jobs USING btree (queue_name, scheduled_at, id) WHERE (finished_at IS NULL);


--
-- Name: index_good_jobs_on_retried_good_job_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_retried_good_job_id ON public.good_jobs USING btree (retried_good_job_id);


--
-- Name: index_good_jobs_on_scheduled_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_scheduled_at ON public.good_jobs USING btree (scheduled_at) WHERE (finished_at IS NULL);


--
-- Name: index_good_jobs_on_scheduled_at_and_queue_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_scheduled_at_and_queue_name ON public.good_jobs USING btree (scheduled_at, queue_name);


--
-- Name: index_good_jobs_on_unfinished_or_errored; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_good_jobs_on_unfinished_or_errored ON public.good_jobs USING btree (id) WHERE ((finished_at IS NULL) OR (error IS NOT NULL));


--
-- Name: index_historical_injuries_on_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_historical_injuries_on_date ON public.historical_injuries USING btree (date);


--
-- Name: index_historical_injuries_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_historical_injuries_on_horse_id ON public.historical_injuries USING btree (horse_id);


--
-- Name: index_historical_injuries_on_injury_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_historical_injuries_on_injury_type ON public.historical_injuries USING btree (injury_type);


--
-- Name: index_horse_appearances_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_horse_appearances_on_horse_id ON public.horse_appearances USING btree (horse_id);


--
-- Name: index_horse_attributes_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_horse_attributes_on_horse_id ON public.horse_attributes USING btree (horse_id);


--
-- Name: index_horse_comments_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horse_comments_on_horse_id ON public.horse_comments USING btree (horse_id);


--
-- Name: index_horse_comments_on_private; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horse_comments_on_private ON public.horse_comments USING btree (private);


--
-- Name: index_horse_comments_on_stable_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horse_comments_on_stable_id ON public.horse_comments USING btree (stable_id);


--
-- Name: index_horse_events_on_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horse_events_on_date ON public.horse_events USING btree (date);


--
-- Name: index_horse_events_on_event_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horse_events_on_event_type ON public.horse_events USING btree (event_type);


--
-- Name: index_horse_events_on_horse_id_and_event_type; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_horse_events_on_horse_id_and_event_type ON public.horse_events USING btree (horse_id, event_type);


--
-- Name: index_horse_genetics_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_horse_genetics_on_horse_id ON public.horse_genetics USING btree (horse_id);


--
-- Name: index_horse_genetics_on_quality; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horse_genetics_on_quality ON public.horse_genetics USING btree (quality);


--
-- Name: index_horse_genetics_on_soundness; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horse_genetics_on_soundness ON public.horse_genetics USING btree (soundness);


--
-- Name: index_horse_jockey_relationships_on_horse_id_and_jockey_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_horse_jockey_relationships_on_horse_id_and_jockey_id ON public.horse_jockey_relationships USING btree (horse_id, jockey_id);


--
-- Name: index_horse_jockey_relationships_on_jockey_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horse_jockey_relationships_on_jockey_id ON public.horse_jockey_relationships USING btree (jockey_id);


--
-- Name: index_horse_sales_on_buyer_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horse_sales_on_buyer_id ON public.horse_sales USING btree (buyer_id);


--
-- Name: index_horse_sales_on_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horse_sales_on_date ON public.horse_sales USING btree (date);


--
-- Name: index_horse_sales_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horse_sales_on_horse_id ON public.horse_sales USING btree (horse_id);


--
-- Name: index_horse_sales_on_seller_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horse_sales_on_seller_id ON public.horse_sales USING btree (seller_id);


--
-- Name: index_horses_on_age; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_age ON public.horses USING btree (age);


--
-- Name: index_horses_on_breeder_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_breeder_id ON public.horses USING btree (breeder_id);


--
-- Name: index_horses_on_dam_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_dam_id ON public.horses USING btree (dam_id);


--
-- Name: index_horses_on_date_of_birth_and_leaser_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_date_of_birth_and_leaser_id ON public.horses USING btree (date_of_birth, leaser_id) WHERE (leaser_id IS NOT NULL);


--
-- Name: index_horses_on_date_of_birth_and_manager_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_date_of_birth_and_manager_id ON public.horses USING btree (date_of_birth, manager_id);


--
-- Name: index_horses_on_date_of_birth_and_owner_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_date_of_birth_and_owner_id ON public.horses USING btree (date_of_birth, owner_id) WHERE (leaser_id IS NULL);


--
-- Name: index_horses_on_date_of_death; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_date_of_death ON public.horses USING btree (date_of_death);


--
-- Name: index_horses_on_gender; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_gender ON public.horses USING btree (gender);


--
-- Name: index_horses_on_leaser_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_leaser_id ON public.horses USING btree (leaser_id);


--
-- Name: index_horses_on_legacy_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_legacy_id ON public.horses USING btree (legacy_id);


--
-- Name: index_horses_on_location_bred_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_location_bred_id ON public.horses USING btree (location_bred_id);


--
-- Name: index_horses_on_manager_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_manager_id ON public.horses USING btree (manager_id);


--
-- Name: index_horses_on_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_name ON public.horses USING btree (name);


--
-- Name: index_horses_on_owner_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_owner_id ON public.horses USING btree (owner_id);


--
-- Name: index_horses_on_public_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_public_id ON public.horses USING btree (public_id);


--
-- Name: index_horses_on_sire_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_sire_id ON public.horses USING btree (sire_id);


--
-- Name: index_horses_on_slug; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_slug ON public.horses USING btree (slug);


--
-- Name: index_horses_on_state; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_state ON public.horses USING btree (state);


--
-- Name: index_horses_on_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_horses_on_type ON public.horses USING btree (type);


--
-- Name: index_injuries_on_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_injuries_on_date ON public.injuries USING btree (date);


--
-- Name: index_injuries_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_injuries_on_horse_id ON public.injuries USING btree (horse_id);


--
-- Name: index_injuries_on_injury_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_injuries_on_injury_type ON public.injuries USING btree (injury_type);


--
-- Name: index_injuries_on_rest_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_injuries_on_rest_date ON public.injuries USING btree (rest_date);


--
-- Name: index_job_stats_on_last_run_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_job_stats_on_last_run_at ON public.job_stats USING btree (last_run_at);


--
-- Name: index_job_stats_on_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_job_stats_on_name ON public.job_stats USING btree (name);


--
-- Name: index_jockeys_on_date_of_birth; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_jockeys_on_date_of_birth ON public.jockeys USING btree (date_of_birth);


--
-- Name: index_jockeys_on_first_name_and_last_name; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_jockeys_on_first_name_and_last_name ON public.jockeys USING btree (first_name, last_name);


--
-- Name: index_jockeys_on_gender; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_jockeys_on_gender ON public.jockeys USING btree (gender);


--
-- Name: index_jockeys_on_height_in_inches; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_jockeys_on_height_in_inches ON public.jockeys USING btree (height_in_inches);


--
-- Name: index_jockeys_on_jockey_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_jockeys_on_jockey_type ON public.jockeys USING btree (jockey_type);


--
-- Name: index_jockeys_on_last_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_jockeys_on_last_name ON public.jockeys USING btree (last_name);


--
-- Name: index_jockeys_on_legacy_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_jockeys_on_legacy_id ON public.jockeys USING btree (legacy_id);


--
-- Name: index_jockeys_on_public_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_jockeys_on_public_id ON public.jockeys USING btree (public_id);


--
-- Name: index_jockeys_on_slug; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_jockeys_on_slug ON public.jockeys USING btree (slug);


--
-- Name: index_jockeys_on_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_jockeys_on_status ON public.jockeys USING btree (status);


--
-- Name: index_jockeys_on_unique_name; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_jockeys_on_unique_name ON public.jockeys USING btree (first_name, lower((last_name)::text));


--
-- Name: index_jockeys_on_weight; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_jockeys_on_weight ON public.jockeys USING btree (weight);


--
-- Name: index_jump_trials_on_comment_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_jump_trials_on_comment_id ON public.jump_trials USING btree (comment_id);


--
-- Name: index_jump_trials_on_horse_id_and_date; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_jump_trials_on_horse_id_and_date ON public.jump_trials USING btree (horse_id, date);


--
-- Name: index_jump_trials_on_jockey_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_jump_trials_on_jockey_id ON public.jump_trials USING btree (jockey_id);


--
-- Name: index_jump_trials_on_racetrack_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_jump_trials_on_racetrack_id ON public.jump_trials USING btree (racetrack_id);


--
-- Name: index_jump_trials_on_time_in_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_jump_trials_on_time_in_seconds ON public.jump_trials USING btree (time_in_seconds);


--
-- Name: index_lease_offers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_lease_offers_on_horse_id ON public.lease_offers USING btree (horse_id);


--
-- Name: index_lease_offers_on_leaser_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_lease_offers_on_leaser_id ON public.lease_offers USING btree (leaser_id);


--
-- Name: index_lease_offers_on_offer_start_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_lease_offers_on_offer_start_date ON public.lease_offers USING btree (offer_start_date);


--
-- Name: index_lease_offers_on_owner_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_lease_offers_on_owner_id ON public.lease_offers USING btree (owner_id);


--
-- Name: index_lease_termination_requests_on_lease_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_lease_termination_requests_on_lease_id ON public.lease_termination_requests USING btree (lease_id);


--
-- Name: index_leases_on_active; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_leases_on_active ON public.leases USING btree (active);


--
-- Name: index_leases_on_early_termination_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_leases_on_early_termination_date ON public.leases USING btree (early_termination_date);


--
-- Name: index_leases_on_end_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_leases_on_end_date ON public.leases USING btree (end_date);


--
-- Name: index_leases_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_leases_on_horse_id ON public.leases USING btree (horse_id) WHERE (active = true);


--
-- Name: index_leases_on_horse_id_and_active; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_leases_on_horse_id_and_active ON public.leases USING btree (horse_id, active);


--
-- Name: index_leases_on_leaser_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_leases_on_leaser_id ON public.leases USING btree (leaser_id);


--
-- Name: index_leases_on_owner_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_leases_on_owner_id ON public.leases USING btree (owner_id);


--
-- Name: index_leases_on_start_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_leases_on_start_date ON public.leases USING btree (start_date);


--
-- Name: index_lifetime_race_records_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_lifetime_race_records_on_horse_id ON public.lifetime_race_records USING btree (horse_id);


--
-- Name: index_locations_on_country_and_name; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_locations_on_country_and_name ON public.locations USING btree (country, name);


--
-- Name: index_locations_on_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_locations_on_name ON public.locations USING btree (name);


--
-- Name: index_notifications_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_notifications_on_user_id ON public.notifications USING btree (user_id);


--
-- Name: index_pg_search_documents_on_searchable_type_and_searchable_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_pg_search_documents_on_searchable_type_and_searchable_id ON public.pg_search_documents USING btree (searchable_type, searchable_id);


--
-- Name: index_race_entries_on_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_entries_on_date ON public.race_entries USING btree (date);


--
-- Name: index_race_entries_on_equipment; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_entries_on_equipment ON public.race_entries USING btree (equipment);


--
-- Name: index_race_entries_on_first_jockey_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_entries_on_first_jockey_id ON public.race_entries USING btree (first_jockey_id);


--
-- Name: index_race_entries_on_horse_id_and_date; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_race_entries_on_horse_id_and_date ON public.race_entries USING btree (horse_id, date);


--
-- Name: index_race_entries_on_jockey_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_entries_on_jockey_id ON public.race_entries USING btree (jockey_id);


--
-- Name: index_race_entries_on_odd_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_entries_on_odd_id ON public.race_entries USING btree (odd_id);


--
-- Name: index_race_entries_on_post_parade; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_entries_on_post_parade ON public.race_entries USING btree (post_parade);


--
-- Name: index_race_entries_on_race_id_and_jockey_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_race_entries_on_race_id_and_jockey_id ON public.race_entries USING btree (race_id, jockey_id);


--
-- Name: index_race_entries_on_racing_style; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_entries_on_racing_style ON public.race_entries USING btree (racing_style);


--
-- Name: index_race_entries_on_second_jockey_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_entries_on_second_jockey_id ON public.race_entries USING btree (second_jockey_id);


--
-- Name: index_race_entries_on_stable_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_entries_on_stable_id ON public.race_entries USING btree (stable_id);


--
-- Name: index_race_entries_on_third_jockey_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_entries_on_third_jockey_id ON public.race_entries USING btree (third_jockey_id);


--
-- Name: index_race_odds_on_display; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_odds_on_display ON public.race_odds USING btree (display);


--
-- Name: index_race_options_on_calculated_maximum_distance; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_options_on_calculated_maximum_distance ON public.race_options USING btree (calculated_maximum_distance);


--
-- Name: index_race_options_on_calculated_minimum_distance; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_options_on_calculated_minimum_distance ON public.race_options USING btree (calculated_minimum_distance);


--
-- Name: index_race_options_on_first_jockey_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_options_on_first_jockey_id ON public.race_options USING btree (first_jockey_id);


--
-- Name: index_race_options_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_race_options_on_horse_id ON public.race_options USING btree (horse_id);


--
-- Name: index_race_options_on_maximum_distance; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_options_on_maximum_distance ON public.race_options USING btree (maximum_distance);


--
-- Name: index_race_options_on_minimum_distance; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_options_on_minimum_distance ON public.race_options USING btree (minimum_distance);


--
-- Name: index_race_options_on_never_switch_to_jumps; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_options_on_never_switch_to_jumps ON public.race_options USING btree (never_switch_to_jumps);


--
-- Name: index_race_options_on_next_race_note_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_options_on_next_race_note_created_at ON public.race_options USING btree (next_race_note_created_at);


--
-- Name: index_race_options_on_racehorse_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_options_on_racehorse_type ON public.race_options USING btree (racehorse_type);


--
-- Name: index_race_options_on_racing_style; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_options_on_racing_style ON public.race_options USING btree (racing_style);


--
-- Name: index_race_options_on_rest_date_for_racing; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_options_on_rest_date_for_racing ON public.race_options USING btree (rest_date_for_racing);


--
-- Name: index_race_options_on_rest_date_for_workouts; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_options_on_rest_date_for_workouts ON public.race_options USING btree (rest_date_for_workouts);


--
-- Name: index_race_options_on_second_jockey_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_options_on_second_jockey_id ON public.race_options USING btree (second_jockey_id);


--
-- Name: index_race_options_on_third_jockey_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_options_on_third_jockey_id ON public.race_options USING btree (third_jockey_id);


--
-- Name: index_race_qualifications_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_race_qualifications_on_horse_id ON public.race_qualifications USING btree (horse_id);


--
-- Name: index_race_records_on_horse_id_and_year_and_surface; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_race_records_on_horse_id_and_year_and_surface ON public.race_records USING btree (horse_id, year, surface);


--
-- Name: index_race_result_horses_on_finish_position; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_result_horses_on_finish_position ON public.race_result_horses USING btree (finish_position);


--
-- Name: index_race_result_horses_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_result_horses_on_horse_id ON public.race_result_horses USING btree (horse_id);


--
-- Name: index_race_result_horses_on_jockey_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_result_horses_on_jockey_id ON public.race_result_horses USING btree (jockey_id);


--
-- Name: index_race_result_horses_on_legacy_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_result_horses_on_legacy_horse_id ON public.race_result_horses USING btree (legacy_horse_id);


--
-- Name: index_race_result_horses_on_odd_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_result_horses_on_odd_id ON public.race_result_horses USING btree (odd_id);


--
-- Name: index_race_result_horses_on_race_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_result_horses_on_race_id ON public.race_result_horses USING btree (race_id);


--
-- Name: index_race_result_horses_on_speed_factor; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_result_horses_on_speed_factor ON public.race_result_horses USING btree (speed_factor);


--
-- Name: index_race_result_horses_on_stable_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_result_horses_on_stable_id ON public.race_result_horses USING btree (stable_id);


--
-- Name: index_race_results_on_age; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_results_on_age ON public.race_results USING btree (age);


--
-- Name: index_race_results_on_condition; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_results_on_condition ON public.race_results USING btree (condition);


--
-- Name: index_race_results_on_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_results_on_date ON public.race_results USING btree (date);


--
-- Name: index_race_results_on_distance; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_results_on_distance ON public.race_results USING btree (distance);


--
-- Name: index_race_results_on_grade; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_results_on_grade ON public.race_results USING btree (grade);


--
-- Name: index_race_results_on_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_results_on_name ON public.race_results USING btree (name);


--
-- Name: index_race_results_on_number; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_results_on_number ON public.race_results USING btree (number);


--
-- Name: index_race_results_on_purse; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_results_on_purse ON public.race_results USING btree (purse);


--
-- Name: index_race_results_on_race_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_results_on_race_type ON public.race_results USING btree (race_type);


--
-- Name: index_race_results_on_slug; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_results_on_slug ON public.race_results USING btree (slug);


--
-- Name: index_race_results_on_surface_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_results_on_surface_id ON public.race_results USING btree (surface_id);


--
-- Name: index_race_results_on_time_in_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_results_on_time_in_seconds ON public.race_results USING btree (time_in_seconds);


--
-- Name: index_race_schedules_on_age; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_schedules_on_age ON public.race_schedules USING btree (age);


--
-- Name: index_race_schedules_on_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_schedules_on_date ON public.race_schedules USING btree (date);


--
-- Name: index_race_schedules_on_day_number; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_schedules_on_day_number ON public.race_schedules USING btree (day_number);


--
-- Name: index_race_schedules_on_distance; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_schedules_on_distance ON public.race_schedules USING btree (distance);


--
-- Name: index_race_schedules_on_female_only; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_schedules_on_female_only ON public.race_schedules USING btree (female_only);


--
-- Name: index_race_schedules_on_grade; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_schedules_on_grade ON public.race_schedules USING btree (grade);


--
-- Name: index_race_schedules_on_male_only; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_schedules_on_male_only ON public.race_schedules USING btree (male_only);


--
-- Name: index_race_schedules_on_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_schedules_on_name ON public.race_schedules USING btree (name);


--
-- Name: index_race_schedules_on_number; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_schedules_on_number ON public.race_schedules USING btree (number);


--
-- Name: index_race_schedules_on_qualification_required; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_schedules_on_qualification_required ON public.race_schedules USING btree (qualification_required);


--
-- Name: index_race_schedules_on_race_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_schedules_on_race_type ON public.race_schedules USING btree (race_type);


--
-- Name: index_race_schedules_on_requires_qualification; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_schedules_on_requires_qualification ON public.race_schedules USING btree (requires_qualification);


--
-- Name: index_race_schedules_on_surface_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_schedules_on_surface_id ON public.race_schedules USING btree (surface_id);


--
-- Name: index_race_series_on_age; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_series_on_age ON public.race_series USING btree (age);


--
-- Name: index_race_series_on_female_only; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_series_on_female_only ON public.race_series USING btree (female_only);


--
-- Name: index_race_series_on_second_race_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_series_on_second_race_id ON public.race_series USING btree (second_race_id);


--
-- Name: index_race_series_on_third_race_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_series_on_third_race_id ON public.race_series USING btree (third_race_id);


--
-- Name: index_race_series_on_title; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_series_on_title ON public.race_series USING btree (title);


--
-- Name: index_race_series_winners_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_series_winners_on_horse_id ON public.race_series_winners USING btree (horse_id);


--
-- Name: index_race_series_winners_on_series_id_and_year; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_race_series_winners_on_series_id_and_year ON public.race_series_winners USING btree (series_id, year);


--
-- Name: index_race_series_winners_on_year; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_race_series_winners_on_year ON public.race_series_winners USING btree (year);


--
-- Name: index_racehorse_metadata_on_at_home; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_metadata_on_at_home ON public.racehorse_metadata USING btree (at_home);


--
-- Name: index_racehorse_metadata_on_currently_injured; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_metadata_on_currently_injured ON public.racehorse_metadata USING btree (currently_injured);


--
-- Name: index_racehorse_metadata_on_energy_grade; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_metadata_on_energy_grade ON public.racehorse_metadata USING btree (energy_grade);


--
-- Name: index_racehorse_metadata_on_fitness_grade; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_metadata_on_fitness_grade ON public.racehorse_metadata USING btree (fitness_grade);


--
-- Name: index_racehorse_metadata_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_racehorse_metadata_on_horse_id ON public.racehorse_metadata USING btree (horse_id);


--
-- Name: index_racehorse_metadata_on_in_transit; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_metadata_on_in_transit ON public.racehorse_metadata USING btree (in_transit);


--
-- Name: index_racehorse_metadata_on_last_injured_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_metadata_on_last_injured_at ON public.racehorse_metadata USING btree (last_injured_at);


--
-- Name: index_racehorse_metadata_on_last_raced_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_metadata_on_last_raced_at ON public.racehorse_metadata USING btree (last_raced_at);


--
-- Name: index_racehorse_metadata_on_last_rested_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_metadata_on_last_rested_at ON public.racehorse_metadata USING btree (last_rested_at);


--
-- Name: index_racehorse_metadata_on_last_shipped_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_metadata_on_last_shipped_at ON public.racehorse_metadata USING btree (last_shipped_at);


--
-- Name: index_racehorse_metadata_on_location_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_metadata_on_location_id ON public.racehorse_metadata USING btree (location_id);


--
-- Name: index_racehorse_metadata_on_location_string; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_metadata_on_location_string ON public.racehorse_metadata USING btree (location_string);


--
-- Name: index_racehorse_metadata_on_next_entry_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_metadata_on_next_entry_date ON public.racehorse_metadata USING btree (next_entry_date);


--
-- Name: index_racehorse_metadata_on_racetrack_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_metadata_on_racetrack_id ON public.racehorse_metadata USING btree (racetrack_id);


--
-- Name: index_racehorse_metadata_on_rest_days_since_last_race; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_metadata_on_rest_days_since_last_race ON public.racehorse_metadata USING btree (rest_days_since_last_race);


--
-- Name: index_racehorse_metadata_on_workouts_since_last_race; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_metadata_on_workouts_since_last_race ON public.racehorse_metadata USING btree (workouts_since_last_race);


--
-- Name: index_racehorse_shipments_on_arrival_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_shipments_on_arrival_date ON public.racehorse_shipments USING btree (arrival_date);


--
-- Name: index_racehorse_shipments_on_ending_location_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_shipments_on_ending_location_id ON public.racehorse_shipments USING btree (ending_location_id);


--
-- Name: index_racehorse_shipments_on_horse_id_and_departure_date; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_racehorse_shipments_on_horse_id_and_departure_date ON public.racehorse_shipments USING btree (horse_id, departure_date);


--
-- Name: index_racehorse_shipments_on_mode; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_shipments_on_mode ON public.racehorse_shipments USING btree (mode);


--
-- Name: index_racehorse_shipments_on_scheduled; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_shipments_on_scheduled ON public.racehorse_shipments USING btree (scheduled);


--
-- Name: index_racehorse_shipments_on_shipping_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_shipments_on_shipping_type ON public.racehorse_shipments USING btree (shipping_type);


--
-- Name: index_racehorse_shipments_on_starting_location_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racehorse_shipments_on_starting_location_id ON public.racehorse_shipments USING btree (starting_location_id);


--
-- Name: index_racetracks_on_location_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_racetracks_on_location_id ON public.racetracks USING btree (location_id);


--
-- Name: index_racetracks_on_name; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_racetracks_on_name ON public.racetracks USING btree (lower((name)::text));


--
-- Name: index_racetracks_on_public_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racetracks_on_public_id ON public.racetracks USING btree (public_id);


--
-- Name: index_racetracks_on_slug; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racetracks_on_slug ON public.racetracks USING btree (slug);


--
-- Name: index_racing_stats_on_energy; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racing_stats_on_energy ON public.racing_stats USING btree (energy);


--
-- Name: index_racing_stats_on_fitness; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racing_stats_on_fitness ON public.racing_stats USING btree (fitness);


--
-- Name: index_racing_stats_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_racing_stats_on_horse_id ON public.racing_stats USING btree (horse_id);


--
-- Name: index_racing_stats_on_natural_energy_current; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racing_stats_on_natural_energy_current ON public.racing_stats USING btree (natural_energy_current);


--
-- Name: index_racing_stats_on_natural_energy_gain; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racing_stats_on_natural_energy_gain ON public.racing_stats USING btree (natural_energy_gain);


--
-- Name: index_racing_stats_on_xp_current; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_racing_stats_on_xp_current ON public.racing_stats USING btree (xp_current);


--
-- Name: index_sale_offers_on_buyer_id_and_new_members_only; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_sale_offers_on_buyer_id_and_new_members_only ON public.sale_offers USING btree (buyer_id, new_members_only);


--
-- Name: index_sale_offers_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_sale_offers_on_horse_id ON public.sale_offers USING btree (horse_id);


--
-- Name: index_sale_offers_on_offer_start_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_sale_offers_on_offer_start_date ON public.sale_offers USING btree (offer_start_date);


--
-- Name: index_sale_offers_on_owner_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_sale_offers_on_owner_id ON public.sale_offers USING btree (owner_id);


--
-- Name: index_sessions_on_old_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_sessions_on_old_id ON public.sessions USING btree (old_id);


--
-- Name: index_sessions_on_old_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_sessions_on_old_user_id ON public.sessions USING btree (old_user_id);


--
-- Name: index_sessions_on_session_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_sessions_on_session_id ON public.sessions USING btree (session_id);


--
-- Name: index_sessions_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_sessions_on_user_id ON public.sessions USING btree (user_id);


--
-- Name: index_settings_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_settings_on_user_id ON public.settings USING btree (user_id);


--
-- Name: index_shipment_routes_on_air_days; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_shipment_routes_on_air_days ON public.shipment_routes USING btree (air_days);


--
-- Name: index_shipment_routes_on_ending_location_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_shipment_routes_on_ending_location_id ON public.shipment_routes USING btree (ending_location_id);


--
-- Name: index_shipment_routes_on_road_days; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_shipment_routes_on_road_days ON public.shipment_routes USING btree (road_days);


--
-- Name: index_stable_annual_race_records_on_fourth_percent; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stable_annual_race_records_on_fourth_percent ON public.stable_annual_race_records USING btree (fourth_percent);


--
-- Name: index_stable_annual_race_records_on_otb_percent; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stable_annual_race_records_on_otb_percent ON public.stable_annual_race_records USING btree (otb_percent);


--
-- Name: index_stable_annual_race_records_on_second_percent; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stable_annual_race_records_on_second_percent ON public.stable_annual_race_records USING btree (second_percent);


--
-- Name: index_stable_annual_race_records_on_stable_id_and_year; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_stable_annual_race_records_on_stable_id_and_year ON public.stable_annual_race_records USING btree (stable_id, year);


--
-- Name: index_stable_annual_race_records_on_stakes_fourth_percent; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stable_annual_race_records_on_stakes_fourth_percent ON public.stable_annual_race_records USING btree (stakes_fourth_percent);


--
-- Name: index_stable_annual_race_records_on_stakes_otb_percent; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stable_annual_race_records_on_stakes_otb_percent ON public.stable_annual_race_records USING btree (stakes_otb_percent);


--
-- Name: index_stable_annual_race_records_on_stakes_second_percent; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stable_annual_race_records_on_stakes_second_percent ON public.stable_annual_race_records USING btree (stakes_second_percent);


--
-- Name: index_stable_annual_race_records_on_stakes_third_percent; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stable_annual_race_records_on_stakes_third_percent ON public.stable_annual_race_records USING btree (stakes_third_percent);


--
-- Name: index_stable_annual_race_records_on_stakes_win_percent; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stable_annual_race_records_on_stakes_win_percent ON public.stable_annual_race_records USING btree (stakes_win_percent);


--
-- Name: index_stable_annual_race_records_on_third_percent; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stable_annual_race_records_on_third_percent ON public.stable_annual_race_records USING btree (third_percent);


--
-- Name: index_stable_annual_race_records_on_win_percent; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stable_annual_race_records_on_win_percent ON public.stable_annual_race_records USING btree (win_percent);


--
-- Name: index_stable_annual_race_records_on_year; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stable_annual_race_records_on_year ON public.stable_annual_race_records USING btree (year);


--
-- Name: index_stable_notes_on_private; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stable_notes_on_private ON public.stable_notes USING btree (private);


--
-- Name: index_stable_notes_on_stable_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stable_notes_on_stable_id ON public.stable_notes USING btree (stable_id);


--
-- Name: index_stable_notes_on_text; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stable_notes_on_text ON public.stable_notes USING btree (text);


--
-- Name: index_stable_notes_on_title; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stable_notes_on_title ON public.stable_notes USING btree (title);


--
-- Name: index_stable_race_records_on_stable_id_and_year_and_surface; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_stable_race_records_on_stable_id_and_year_and_surface ON public.stable_race_records USING btree (stable_id, year, surface);


--
-- Name: index_stables_on_available_balance; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stables_on_available_balance ON public.stables USING btree (available_balance);


--
-- Name: index_stables_on_last_online_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stables_on_last_online_at ON public.stables USING btree (last_online_at);


--
-- Name: index_stables_on_legacy_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stables_on_legacy_id ON public.stables USING btree (legacy_id);


--
-- Name: index_stables_on_name; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_stables_on_name ON public.stables USING btree (lower((name)::text));


--
-- Name: index_stables_on_public_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stables_on_public_id ON public.stables USING btree (public_id);


--
-- Name: index_stables_on_racetrack_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stables_on_racetrack_id ON public.stables USING btree (racetrack_id);


--
-- Name: index_stables_on_slug; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stables_on_slug ON public.stables USING btree (slug);


--
-- Name: index_stables_on_total_balance; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stables_on_total_balance ON public.stables USING btree (total_balance);


--
-- Name: index_stables_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_stables_on_user_id ON public.stables USING btree (user_id);


--
-- Name: index_stallion_options_on_approval_required; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stallion_options_on_approval_required ON public.stallion_options USING btree (approval_required);


--
-- Name: index_stallion_options_on_breed_to_game_mares; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stallion_options_on_breed_to_game_mares ON public.stallion_options USING btree (breed_to_game_mares);


--
-- Name: index_stallion_options_on_outside_mares_allowed; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stallion_options_on_outside_mares_allowed ON public.stallion_options USING btree (outside_mares_allowed);


--
-- Name: index_stallion_options_on_outside_mares_count; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stallion_options_on_outside_mares_count ON public.stallion_options USING btree (outside_mares_count);


--
-- Name: index_stallion_options_on_outside_mares_per_stable; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stallion_options_on_outside_mares_per_stable ON public.stallion_options USING btree (outside_mares_per_stable);


--
-- Name: index_stallion_options_on_stud_fee; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stallion_options_on_stud_fee ON public.stallion_options USING btree (stud_fee);


--
-- Name: index_stallion_options_on_stud_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_stallion_options_on_stud_id ON public.stallion_options USING btree (stud_id);


--
-- Name: index_stallion_options_on_total_booked_count; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stallion_options_on_total_booked_count ON public.stallion_options USING btree (total_booked_count);


--
-- Name: index_stud_breeders_cup_nominations_on_stud_id_and_year; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_stud_breeders_cup_nominations_on_stud_id_and_year ON public.stud_breeders_cup_nominations USING btree (stud_id, year);


--
-- Name: index_stud_breeders_cup_nominations_on_year; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_stud_breeders_cup_nominations_on_year ON public.stud_breeders_cup_nominations USING btree (year);


--
-- Name: index_stud_foal_records_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_stud_foal_records_on_horse_id ON public.stud_foal_records USING btree (horse_id);


--
-- Name: index_supplemental_breeders_cup_nominations_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_supplemental_breeders_cup_nominations_on_horse_id ON public.supplemental_breeders_cup_nominations USING btree (horse_id);


--
-- Name: index_supplemental_breeders_cup_nominations_on_race_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_supplemental_breeders_cup_nominations_on_race_id ON public.supplemental_breeders_cup_nominations USING btree (race_id);


--
-- Name: index_supplemental_breeders_cup_nominations_on_year; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_supplemental_breeders_cup_nominations_on_year ON public.supplemental_breeders_cup_nominations USING btree (year);


--
-- Name: index_track_season_info_on_location_id_and_season; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_track_season_info_on_location_id_and_season ON public.track_season_info USING btree (location_id, season);


--
-- Name: index_track_surfaces_on_racetrack_id_and_surface; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_track_surfaces_on_racetrack_id_and_surface ON public.track_surfaces USING btree (racetrack_id, surface);


--
-- Name: index_training_schedules_horses_on_horse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_training_schedules_horses_on_horse_id ON public.training_schedules_horses USING btree (horse_id);


--
-- Name: index_training_schedules_horses_on_training_schedule_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_training_schedules_horses_on_training_schedule_id ON public.training_schedules_horses USING btree (training_schedule_id);


--
-- Name: index_training_schedules_on_friday_activities; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_training_schedules_on_friday_activities ON public.training_schedules USING gin (friday_activities);


--
-- Name: index_training_schedules_on_lowercase_name; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_training_schedules_on_lowercase_name ON public.training_schedules USING btree (stable_id, lower((name)::text));


--
-- Name: index_training_schedules_on_monday_activities; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_training_schedules_on_monday_activities ON public.training_schedules USING gin (monday_activities);


--
-- Name: index_training_schedules_on_saturday_activities; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_training_schedules_on_saturday_activities ON public.training_schedules USING gin (saturday_activities);


--
-- Name: index_training_schedules_on_stable_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_training_schedules_on_stable_id ON public.training_schedules USING btree (stable_id);


--
-- Name: index_training_schedules_on_sunday_activities; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_training_schedules_on_sunday_activities ON public.training_schedules USING gin (sunday_activities);


--
-- Name: index_training_schedules_on_thursday_activities; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_training_schedules_on_thursday_activities ON public.training_schedules USING gin (thursday_activities);


--
-- Name: index_training_schedules_on_tuesday_activities; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_training_schedules_on_tuesday_activities ON public.training_schedules USING gin (tuesday_activities);


--
-- Name: index_training_schedules_on_wednesday_activities; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_training_schedules_on_wednesday_activities ON public.training_schedules USING gin (wednesday_activities);


--
-- Name: index_user_activities_on_activities; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_user_activities_on_activities ON public.user_activities USING gin (activities);


--
-- Name: index_user_activities_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_user_activities_on_user_id ON public.user_activities USING btree (user_id);


--
-- Name: index_user_push_subscriptions_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_user_push_subscriptions_on_user_id ON public.user_push_subscriptions USING btree (user_id);


--
-- Name: index_users_on_admin; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_users_on_admin ON public.users USING btree (admin) WHERE (discarded_at IS NOT NULL);


--
-- Name: index_users_on_developer; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_users_on_developer ON public.users USING btree (developer) WHERE (discarded_at IS NOT NULL);


--
-- Name: index_users_on_discourse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_users_on_discourse_id ON public.users USING btree (discourse_id) WHERE (discarded_at IS NOT NULL);


--
-- Name: index_users_on_email; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_users_on_email ON public.users USING btree (lower((email)::text)) WHERE (discarded_at IS NULL);


--
-- Name: index_users_on_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_users_on_name ON public.users USING btree (name) WHERE (discarded_at IS NOT NULL);


--
-- Name: index_users_on_public_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_users_on_public_id ON public.users USING btree (public_id) WHERE (discarded_at IS NOT NULL);


--
-- Name: index_users_on_slug; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_users_on_slug ON public.users USING btree (slug) WHERE (discarded_at IS NOT NULL);


--
-- Name: index_users_on_username; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_users_on_username ON public.users USING btree (username) WHERE (discarded_at IS NOT NULL);


--
-- Name: index_weather_forecasts_on_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_weather_forecasts_on_date ON public.weather_forecasts USING btree (date);


--
-- Name: index_weather_forecasts_on_surface_id_and_date; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_weather_forecasts_on_surface_id_and_date ON public.weather_forecasts USING btree (surface_id, date);


--
-- Name: index_workout_activities_on_activity; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workout_activities_on_activity ON public.workout_activities USING btree (activity);


--
-- Name: index_workout_activities_on_activity_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workout_activities_on_activity_index ON public.workout_activities USING btree (activity_index);


--
-- Name: index_workout_activities_on_distance; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workout_activities_on_distance ON public.workout_activities USING btree (distance);


--
-- Name: index_workout_activities_on_time_in_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workout_activities_on_time_in_seconds ON public.workout_activities USING btree (time_in_seconds);


--
-- Name: index_workout_activities_on_workout_id_and_activity; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_workout_activities_on_workout_id_and_activity ON public.workout_activities USING btree (workout_id, activity);


--
-- Name: index_workout_activities_on_workout_id_and_activity_index; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_workout_activities_on_workout_id_and_activity_index ON public.workout_activities USING btree (workout_id, activity_index);


--
-- Name: index_workout_comments_on_stat; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workout_comments_on_stat ON public.workout_comments USING btree (stat);


--
-- Name: index_workout_comments_on_stat_value; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workout_comments_on_stat_value ON public.workout_comments USING btree (stat_value);


--
-- Name: index_workout_stats_on_activity; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workout_stats_on_activity ON public.workout_stats USING btree (activity);


--
-- Name: index_workout_stats_on_best_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workout_stats_on_best_date ON public.workout_stats USING btree (best_date);


--
-- Name: index_workout_stats_on_best_time_in_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workout_stats_on_best_time_in_seconds ON public.workout_stats USING btree (best_time_in_seconds);


--
-- Name: index_workout_stats_on_horse_id_and_activity; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_workout_stats_on_horse_id_and_activity ON public.workout_stats USING btree (horse_id, activity);


--
-- Name: index_workout_stats_on_recent_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workout_stats_on_recent_date ON public.workout_stats USING btree (recent_date);


--
-- Name: index_workout_stats_on_recent_time_in_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workout_stats_on_recent_time_in_seconds ON public.workout_stats USING btree (recent_time_in_seconds);


--
-- Name: index_workouts_on_auto; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workouts_on_auto ON public.workouts USING btree (auto);


--
-- Name: index_workouts_on_comment_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workouts_on_comment_id ON public.workouts USING btree (comment_id);


--
-- Name: index_workouts_on_condition; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workouts_on_condition ON public.workouts USING btree (condition);


--
-- Name: index_workouts_on_confidence; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workouts_on_confidence ON public.workouts USING btree (confidence);


--
-- Name: index_workouts_on_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workouts_on_date ON public.workouts USING btree (date);


--
-- Name: index_workouts_on_effort; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workouts_on_effort ON public.workouts USING btree (effort);


--
-- Name: index_workouts_on_equipment; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workouts_on_equipment ON public.workouts USING btree (equipment);


--
-- Name: index_workouts_on_horse_id_and_date; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_workouts_on_horse_id_and_date ON public.workouts USING btree (horse_id, date);


--
-- Name: index_workouts_on_jockey_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workouts_on_jockey_id ON public.workouts USING btree (jockey_id);


--
-- Name: index_workouts_on_location_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workouts_on_location_id ON public.workouts USING btree (location_id);


--
-- Name: index_workouts_on_racetrack_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workouts_on_racetrack_id ON public.workouts USING btree (racetrack_id);


--
-- Name: index_workouts_on_special_event; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workouts_on_special_event ON public.workouts USING btree (special_event);


--
-- Name: index_workouts_on_surface_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workouts_on_surface_id ON public.workouts USING btree (surface_id);


--
-- Name: index_workouts_on_time_in_seconds; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_workouts_on_time_in_seconds ON public.workouts USING btree (time_in_seconds);


--
-- Name: stable_notes fk_rails_004315d530; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stable_notes
    ADD CONSTRAINT fk_rails_004315d530 FOREIGN KEY (stable_id) REFERENCES public.stables(id);


--
-- Name: race_options fk_rails_01f82343eb; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_options
    ADD CONSTRAINT fk_rails_01f82343eb FOREIGN KEY (second_jockey_id) REFERENCES public.jockeys(id);


--
-- Name: workouts fk_rails_049e476bcd; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workouts
    ADD CONSTRAINT fk_rails_049e476bcd FOREIGN KEY (jockey_id) REFERENCES public.jockeys(id);


--
-- Name: race_results fk_rails_06818a8fab; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_results
    ADD CONSTRAINT fk_rails_06818a8fab FOREIGN KEY (surface_id) REFERENCES public.track_surfaces(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: race_schedules fk_rails_0831641203; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_schedules
    ADD CONSTRAINT fk_rails_0831641203 FOREIGN KEY (surface_id) REFERENCES public.track_surfaces(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: sale_offers fk_rails_09052401bc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sale_offers
    ADD CONSTRAINT fk_rails_09052401bc FOREIGN KEY (owner_id) REFERENCES public.stables(id);


--
-- Name: famous_stud_nominations fk_rails_090fdc827e; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.famous_stud_nominations
    ADD CONSTRAINT fk_rails_090fdc827e FOREIGN KEY (dam_id) REFERENCES public.horses(id);


--
-- Name: horse_comments fk_rails_0ae080edc5; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_comments
    ADD CONSTRAINT fk_rails_0ae080edc5 FOREIGN KEY (stable_id) REFERENCES public.stables(id);


--
-- Name: horse_sales fk_rails_0b809fb199; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_sales
    ADD CONSTRAINT fk_rails_0b809fb199 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: workout_stats fk_rails_0be98d1821; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workout_stats
    ADD CONSTRAINT fk_rails_0be98d1821 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: race_entries fk_rails_0d25b537c4; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_entries
    ADD CONSTRAINT fk_rails_0d25b537c4 FOREIGN KEY (jockey_id) REFERENCES public.jockeys(id);


--
-- Name: horses fk_rails_0e19a25fa6; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horses
    ADD CONSTRAINT fk_rails_0e19a25fa6 FOREIGN KEY (manager_id) REFERENCES public.stables(id);


--
-- Name: auction_horses fk_rails_0ff758e7f8; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auction_horses
    ADD CONSTRAINT fk_rails_0ff758e7f8 FOREIGN KEY (auction_id) REFERENCES public.auctions(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: horse_genetics fk_rails_10e493203b; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_genetics
    ADD CONSTRAINT fk_rails_10e493203b FOREIGN KEY (horse_id) REFERENCES public.horses(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: racehorse_shipments fk_rails_11743aea75; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.racehorse_shipments
    ADD CONSTRAINT fk_rails_11743aea75 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: workouts fk_rails_1177451f68; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workouts
    ADD CONSTRAINT fk_rails_1177451f68 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: shipment_routes fk_rails_132893d71e; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipment_routes
    ADD CONSTRAINT fk_rails_132893d71e FOREIGN KEY (starting_location_id) REFERENCES public.locations(id);


--
-- Name: breeders_cup_potential_entries fk_rails_18eaad1c6b; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_cup_potential_entries
    ADD CONSTRAINT fk_rails_18eaad1c6b FOREIGN KEY (race_id) REFERENCES public.race_schedules(id);


--
-- Name: breeders_series_potential_entries fk_rails_1bd1aadf0b; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_series_potential_entries
    ADD CONSTRAINT fk_rails_1bd1aadf0b FOREIGN KEY (stable_id) REFERENCES public.stables(id);


--
-- Name: race_result_horses fk_rails_1fdef5dc32; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_result_horses
    ADD CONSTRAINT fk_rails_1fdef5dc32 FOREIGN KEY (race_id) REFERENCES public.race_results(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: race_series_winners fk_rails_216bbc2266; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_series_winners
    ADD CONSTRAINT fk_rails_216bbc2266 FOREIGN KEY (series_id) REFERENCES public.race_series(id);


--
-- Name: breeders_cup_potential_entries fk_rails_22428bae28; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_cup_potential_entries
    ADD CONSTRAINT fk_rails_22428bae28 FOREIGN KEY (stable_id) REFERENCES public.stables(id);


--
-- Name: racehorse_metadata fk_rails_2685265a1f; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.racehorse_metadata
    ADD CONSTRAINT fk_rails_2685265a1f FOREIGN KEY (racetrack_id) REFERENCES public.racetracks(id);


--
-- Name: user_push_subscriptions fk_rails_2762779401; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_push_subscriptions
    ADD CONSTRAINT fk_rails_2762779401 FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: future_race_entries fk_rails_2947652e21; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.future_race_entries
    ADD CONSTRAINT fk_rails_2947652e21 FOREIGN KEY (first_jockey_id) REFERENCES public.jockeys(id);


--
-- Name: weather_forecasts fk_rails_2d379c6da6; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.weather_forecasts
    ADD CONSTRAINT fk_rails_2d379c6da6 FOREIGN KEY (surface_id) REFERENCES public.track_surfaces(id);


--
-- Name: eclipse_award_votes fk_rails_2d7bdcb81f; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eclipse_award_votes
    ADD CONSTRAINT fk_rails_2d7bdcb81f FOREIGN KEY (contender_id) REFERENCES public.eclipse_award_contenders(id);


--
-- Name: auction_consignment_configs fk_rails_2d96c0c08a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auction_consignment_configs
    ADD CONSTRAINT fk_rails_2d96c0c08a FOREIGN KEY (auction_id) REFERENCES public.auctions(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: stallion_options fk_rails_2ef74eb1f9; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stallion_options
    ADD CONSTRAINT fk_rails_2ef74eb1f9 FOREIGN KEY (stud_id) REFERENCES public.horses(id);


--
-- Name: future_race_entries fk_rails_30632c54bf; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.future_race_entries
    ADD CONSTRAINT fk_rails_30632c54bf FOREIGN KEY (third_jockey_id) REFERENCES public.jockeys(id);


--
-- Name: race_series fk_rails_32b193c416; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_series
    ADD CONSTRAINT fk_rails_32b193c416 FOREIGN KEY (third_race_id) REFERENCES public.race_schedules(id);


--
-- Name: stables fk_rails_337ce4ea4d; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stables
    ADD CONSTRAINT fk_rails_337ce4ea4d FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: racehorse_shipments fk_rails_3480687307; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.racehorse_shipments
    ADD CONSTRAINT fk_rails_3480687307 FOREIGN KEY (starting_location_id) REFERENCES public.locations(id);


--
-- Name: supplemental_breeders_cup_nominations fk_rails_36e2b07f80; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplemental_breeders_cup_nominations
    ADD CONSTRAINT fk_rails_36e2b07f80 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: race_options fk_rails_380027c283; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_options
    ADD CONSTRAINT fk_rails_380027c283 FOREIGN KEY (third_jockey_id) REFERENCES public.jockeys(id);


--
-- Name: breedings fk_rails_3905bb7408; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breedings
    ADD CONSTRAINT fk_rails_3905bb7408 FOREIGN KEY (mare_id) REFERENCES public.horses(id);


--
-- Name: injuries fk_rails_3f46265a72; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.injuries
    ADD CONSTRAINT fk_rails_3f46265a72 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: lease_termination_requests fk_rails_413af159d7; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lease_termination_requests
    ADD CONSTRAINT fk_rails_413af159d7 FOREIGN KEY (lease_id) REFERENCES public.leases(id);


--
-- Name: workouts fk_rails_41bba41962; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workouts
    ADD CONSTRAINT fk_rails_41bba41962 FOREIGN KEY (location_id) REFERENCES public.locations(id);


--
-- Name: claims fk_rails_47eefda5dc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.claims
    ADD CONSTRAINT fk_rails_47eefda5dc FOREIGN KEY (claimer_id) REFERENCES public.stables(id);


--
-- Name: broodmare_shipments fk_rails_4b660bbb6a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.broodmare_shipments
    ADD CONSTRAINT fk_rails_4b660bbb6a FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: breeders_series_potential_entries fk_rails_509c17b7ed; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_series_potential_entries
    ADD CONSTRAINT fk_rails_509c17b7ed FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: breedings fk_rails_51aefdd74c; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breedings
    ADD CONSTRAINT fk_rails_51aefdd74c FOREIGN KEY (first_foal_id) REFERENCES public.horses(id);


--
-- Name: breedings fk_rails_52d06a70cd; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breedings
    ADD CONSTRAINT fk_rails_52d06a70cd FOREIGN KEY (stable_id) REFERENCES public.stables(id);


--
-- Name: leases fk_rails_53972bd5e0; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leases
    ADD CONSTRAINT fk_rails_53972bd5e0 FOREIGN KEY (owner_id) REFERENCES public.stables(id);


--
-- Name: horse_jockey_relationships fk_rails_54ae17d60f; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_jockey_relationships
    ADD CONSTRAINT fk_rails_54ae17d60f FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: settings fk_rails_5676777bf1; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.settings
    ADD CONSTRAINT fk_rails_5676777bf1 FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: training_schedules_horses fk_rails_5699b9eba5; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.training_schedules_horses
    ADD CONSTRAINT fk_rails_5699b9eba5 FOREIGN KEY (horse_id) REFERENCES public.horses(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: user_activities fk_rails_56e545161c; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_activities
    ADD CONSTRAINT fk_rails_56e545161c FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: jump_trials fk_rails_57755b0ae8; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jump_trials
    ADD CONSTRAINT fk_rails_57755b0ae8 FOREIGN KEY (jockey_id) REFERENCES public.jockeys(id);


--
-- Name: sale_offers fk_rails_58132ad6b6; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sale_offers
    ADD CONSTRAINT fk_rails_58132ad6b6 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: race_result_horses fk_rails_5a43ac707f; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_result_horses
    ADD CONSTRAINT fk_rails_5a43ac707f FOREIGN KEY (horse_id) REFERENCES public.horses(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: breedings fk_rails_5eecde6c7a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breedings
    ADD CONSTRAINT fk_rails_5eecde6c7a FOREIGN KEY (second_foal_id) REFERENCES public.horses(id);


--
-- Name: budget_transactions fk_rails_5fead07b30; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.budget_transactions
    ADD CONSTRAINT fk_rails_5fead07b30 FOREIGN KEY (stable_id) REFERENCES public.stables(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: racehorse_shipments fk_rails_61598134a3; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.racehorse_shipments
    ADD CONSTRAINT fk_rails_61598134a3 FOREIGN KEY (ending_location_id) REFERENCES public.locations(id);


--
-- Name: workouts fk_rails_62b0d2407d; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workouts
    ADD CONSTRAINT fk_rails_62b0d2407d FOREIGN KEY (comment_id) REFERENCES public.workout_comments(id);


--
-- Name: auction_horses fk_rails_68ba859655; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auction_horses
    ADD CONSTRAINT fk_rails_68ba859655 FOREIGN KEY (horse_id) REFERENCES public.horses(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: breeders_series_nominations fk_rails_6bd999aae9; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_series_nominations
    ADD CONSTRAINT fk_rails_6bd999aae9 FOREIGN KEY (stable_id) REFERENCES public.stables(id);


--
-- Name: stables fk_rails_6c0fff5a3e; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stables
    ADD CONSTRAINT fk_rails_6c0fff5a3e FOREIGN KEY (racetrack_id) REFERENCES public.racetracks(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: race_entries fk_rails_701c85b5f6; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_entries
    ADD CONSTRAINT fk_rails_701c85b5f6 FOREIGN KEY (stable_id) REFERENCES public.stables(id);


--
-- Name: racetracks fk_rails_7135862009; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.racetracks
    ADD CONSTRAINT fk_rails_7135862009 FOREIGN KEY (location_id) REFERENCES public.locations(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: race_result_horses fk_rails_7254168319; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_result_horses
    ADD CONSTRAINT fk_rails_7254168319 FOREIGN KEY (odd_id) REFERENCES public.race_odds(id);


--
-- Name: breeders_series_potential_entries fk_rails_7424239e06; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_series_potential_entries
    ADD CONSTRAINT fk_rails_7424239e06 FOREIGN KEY (first_race_id) REFERENCES public.race_schedules(id);


--
-- Name: sale_offers fk_rails_7486325072; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sale_offers
    ADD CONSTRAINT fk_rails_7486325072 FOREIGN KEY (buyer_id) REFERENCES public.stables(id);


--
-- Name: horse_comments fk_rails_761da1d142; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_comments
    ADD CONSTRAINT fk_rails_761da1d142 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: breedings fk_rails_7b2e65f69a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breedings
    ADD CONSTRAINT fk_rails_7b2e65f69a FOREIGN KEY (stud_id) REFERENCES public.horses(id);


--
-- Name: broodmare_shipments fk_rails_7e5650d355; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.broodmare_shipments
    ADD CONSTRAINT fk_rails_7e5650d355 FOREIGN KEY (starting_farm_id) REFERENCES public.stables(id);


--
-- Name: future_race_entries fk_rails_83ce026761; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.future_race_entries
    ADD CONSTRAINT fk_rails_83ce026761 FOREIGN KEY (second_jockey_id) REFERENCES public.jockeys(id);


--
-- Name: horses fk_rails_86505356a0; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horses
    ADD CONSTRAINT fk_rails_86505356a0 FOREIGN KEY (leaser_id) REFERENCES public.stables(id);


--
-- Name: race_entries fk_rails_8658d2cce7; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_entries
    ADD CONSTRAINT fk_rails_8658d2cce7 FOREIGN KEY (first_jockey_id) REFERENCES public.jockeys(id);


--
-- Name: track_surfaces fk_rails_8a3fdd3bd1; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.track_surfaces
    ADD CONSTRAINT fk_rails_8a3fdd3bd1 FOREIGN KEY (racetrack_id) REFERENCES public.racetracks(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: race_entries fk_rails_8a4149a29a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_entries
    ADD CONSTRAINT fk_rails_8a4149a29a FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: racing_stats fk_rails_8a43836593; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.racing_stats
    ADD CONSTRAINT fk_rails_8a43836593 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: race_series_winners fk_rails_8e489bb23a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_series_winners
    ADD CONSTRAINT fk_rails_8e489bb23a FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: famous_stud_nominations fk_rails_8e5d211f17; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.famous_stud_nominations
    ADD CONSTRAINT fk_rails_8e5d211f17 FOREIGN KEY (sire_id) REFERENCES public.horses(id);


--
-- Name: breeders_cup_nominations fk_rails_9113856ed2; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_cup_nominations
    ADD CONSTRAINT fk_rails_9113856ed2 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: jump_trials fk_rails_919986e46a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jump_trials
    ADD CONSTRAINT fk_rails_919986e46a FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: boardings fk_rails_91c5c287e6; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.boardings
    ADD CONSTRAINT fk_rails_91c5c287e6 FOREIGN KEY (location_id) REFERENCES public.locations(id);


--
-- Name: future_race_entries fk_rails_92359a897e; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.future_race_entries
    ADD CONSTRAINT fk_rails_92359a897e FOREIGN KEY (stable_id) REFERENCES public.stables(id);


--
-- Name: race_entries fk_rails_925294d708; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_entries
    ADD CONSTRAINT fk_rails_925294d708 FOREIGN KEY (odd_id) REFERENCES public.race_odds(id);


--
-- Name: eclipse_award_votes fk_rails_97316f8cc5; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eclipse_award_votes
    ADD CONSTRAINT fk_rails_97316f8cc5 FOREIGN KEY (voter_id) REFERENCES public.stables(id);


--
-- Name: race_result_horses fk_rails_98b699570e; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_result_horses
    ADD CONSTRAINT fk_rails_98b699570e FOREIGN KEY (stable_id) REFERENCES public.stables(id);


--
-- Name: horses fk_rails_99146e7c92; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horses
    ADD CONSTRAINT fk_rails_99146e7c92 FOREIGN KEY (owner_id) REFERENCES public.stables(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: activity_points fk_rails_9921842c69; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.activity_points
    ADD CONSTRAINT fk_rails_9921842c69 FOREIGN KEY (budget_id) REFERENCES public.budget_transactions(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: active_storage_variant_records fk_rails_993965df05; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_variant_records
    ADD CONSTRAINT fk_rails_993965df05 FOREIGN KEY (blob_id) REFERENCES public.active_storage_blobs(id);


--
-- Name: jump_trials fk_rails_99433bffc7; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jump_trials
    ADD CONSTRAINT fk_rails_99433bffc7 FOREIGN KEY (racetrack_id) REFERENCES public.racetracks(id);


--
-- Name: race_series fk_rails_99ee4ccbd0; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_series
    ADD CONSTRAINT fk_rails_99ee4ccbd0 FOREIGN KEY (first_race_id) REFERENCES public.race_schedules(id);


--
-- Name: horse_sales fk_rails_9e272e949b; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_sales
    ADD CONSTRAINT fk_rails_9e272e949b FOREIGN KEY (seller_id) REFERENCES public.stables(id);


--
-- Name: activity_points fk_rails_a3b05b12f2; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.activity_points
    ADD CONSTRAINT fk_rails_a3b05b12f2 FOREIGN KEY (stable_id) REFERENCES public.stables(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: training_schedules_horses fk_rails_a48e7af8f9; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.training_schedules_horses
    ADD CONSTRAINT fk_rails_a48e7af8f9 FOREIGN KEY (training_schedule_id) REFERENCES public.training_schedules(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: future_race_entries fk_rails_a52f4526d8; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.future_race_entries
    ADD CONSTRAINT fk_rails_a52f4526d8 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: claims fk_rails_a5ff22eb50; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.claims
    ADD CONSTRAINT fk_rails_a5ff22eb50 FOREIGN KEY (entry_id) REFERENCES public.race_entries(id);


--
-- Name: auction_bids fk_rails_a66160d8e4; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auction_bids
    ADD CONSTRAINT fk_rails_a66160d8e4 FOREIGN KEY (auction_id) REFERENCES public.auctions(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: horse_attributes fk_rails_a783c29acc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_attributes
    ADD CONSTRAINT fk_rails_a783c29acc FOREIGN KEY (horse_id) REFERENCES public.horses(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: race_options fk_rails_a899329ee8; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_options
    ADD CONSTRAINT fk_rails_a899329ee8 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: broodmare_shipments fk_rails_a92440001b; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.broodmare_shipments
    ADD CONSTRAINT fk_rails_a92440001b FOREIGN KEY (ending_farm_id) REFERENCES public.stables(id);


--
-- Name: auction_bids fk_rails_ad9350f9f6; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auction_bids
    ADD CONSTRAINT fk_rails_ad9350f9f6 FOREIGN KEY (bidder_id) REFERENCES public.stables(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: notifications fk_rails_b080fb4855; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT fk_rails_b080fb4855 FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: horses fk_rails_b1757e50ec; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horses
    ADD CONSTRAINT fk_rails_b1757e50ec FOREIGN KEY (breeder_id) REFERENCES public.stables(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: leases fk_rails_b1c449ef3a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leases
    ADD CONSTRAINT fk_rails_b1c449ef3a FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: lease_offers fk_rails_b25d1a1f1b; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lease_offers
    ADD CONSTRAINT fk_rails_b25d1a1f1b FOREIGN KEY (owner_id) REFERENCES public.stables(id);


--
-- Name: horse_sales fk_rails_b43ef5c431; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_sales
    ADD CONSTRAINT fk_rails_b43ef5c431 FOREIGN KEY (buyer_id) REFERENCES public.stables(id);


--
-- Name: breeding_stats fk_rails_b5dc8646e6; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeding_stats
    ADD CONSTRAINT fk_rails_b5dc8646e6 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: boardings fk_rails_b7a9ec2495; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.boardings
    ADD CONSTRAINT fk_rails_b7a9ec2495 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: race_series fk_rails_ba1a11a16a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_series
    ADD CONSTRAINT fk_rails_ba1a11a16a FOREIGN KEY (second_race_id) REFERENCES public.race_schedules(id);


--
-- Name: horse_events fk_rails_bcdc776af0; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_events
    ADD CONSTRAINT fk_rails_bcdc776af0 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: famous_stud_nominations fk_rails_c0c87d9508; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.famous_stud_nominations
    ADD CONSTRAINT fk_rails_c0c87d9508 FOREIGN KEY (submitter_id) REFERENCES public.users(id);


--
-- Name: active_storage_attachments fk_rails_c3b3935057; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_attachments
    ADD CONSTRAINT fk_rails_c3b3935057 FOREIGN KEY (blob_id) REFERENCES public.active_storage_blobs(id);


--
-- Name: racehorse_metadata fk_rails_c4775ac331; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.racehorse_metadata
    ADD CONSTRAINT fk_rails_c4775ac331 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: future_events fk_rails_c4d2e5e811; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.future_events
    ADD CONSTRAINT fk_rails_c4d2e5e811 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: training_schedules fk_rails_c52806e045; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.training_schedules
    ADD CONSTRAINT fk_rails_c52806e045 FOREIGN KEY (stable_id) REFERENCES public.stables(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: auction_bids fk_rails_c7783844e2; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auction_bids
    ADD CONSTRAINT fk_rails_c7783844e2 FOREIGN KEY (horse_id) REFERENCES public.auction_horses(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: auction_horses fk_rails_cb41915e73; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auction_horses
    ADD CONSTRAINT fk_rails_cb41915e73 FOREIGN KEY (seller_id) REFERENCES public.stables(id);


--
-- Name: breeders_cup_potential_entries fk_rails_d10cdcb19c; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_cup_potential_entries
    ADD CONSTRAINT fk_rails_d10cdcb19c FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: famous_stud_votes fk_rails_d1bc2b8de1; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.famous_stud_votes
    ADD CONSTRAINT fk_rails_d1bc2b8de1 FOREIGN KEY (voter_id) REFERENCES public.users(id);


--
-- Name: horses fk_rails_d484f5dff4; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horses
    ADD CONSTRAINT fk_rails_d484f5dff4 FOREIGN KEY (sire_id) REFERENCES public.horses(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: workout_activities fk_rails_d6103b1015; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workout_activities
    ADD CONSTRAINT fk_rails_d6103b1015 FOREIGN KEY (workout_id) REFERENCES public.workouts(id);


--
-- Name: future_race_entries fk_rails_de9df9406c; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.future_race_entries
    ADD CONSTRAINT fk_rails_de9df9406c FOREIGN KEY (race_id) REFERENCES public.race_schedules(id);


--
-- Name: leases fk_rails_e02745fa92; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leases
    ADD CONSTRAINT fk_rails_e02745fa92 FOREIGN KEY (leaser_id) REFERENCES public.stables(id);


--
-- Name: race_entries fk_rails_e0db8a9c1c; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_entries
    ADD CONSTRAINT fk_rails_e0db8a9c1c FOREIGN KEY (third_jockey_id) REFERENCES public.jockeys(id);


--
-- Name: breeders_series_potential_entries fk_rails_e0e40b13b8; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_series_potential_entries
    ADD CONSTRAINT fk_rails_e0e40b13b8 FOREIGN KEY (second_race_id) REFERENCES public.race_schedules(id);


--
-- Name: shipment_routes fk_rails_e3744a828e; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipment_routes
    ADD CONSTRAINT fk_rails_e3744a828e FOREIGN KEY (ending_location_id) REFERENCES public.locations(id);


--
-- Name: racehorse_metadata fk_rails_e3cb002fdf; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.racehorse_metadata
    ADD CONSTRAINT fk_rails_e3cb002fdf FOREIGN KEY (location_id) REFERENCES public.locations(id);


--
-- Name: lease_offers fk_rails_e4810d6ca8; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lease_offers
    ADD CONSTRAINT fk_rails_e4810d6ca8 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: historical_injuries fk_rails_e4cca4bab6; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.historical_injuries
    ADD CONSTRAINT fk_rails_e4cca4bab6 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: horses fk_rails_e50f0d1f41; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horses
    ADD CONSTRAINT fk_rails_e50f0d1f41 FOREIGN KEY (location_bred_id) REFERENCES public.locations(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: race_options fk_rails_e55e3a4cf5; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_options
    ADD CONSTRAINT fk_rails_e55e3a4cf5 FOREIGN KEY (first_jockey_id) REFERENCES public.jockeys(id);


--
-- Name: jump_trials fk_rails_e6a94debd8; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jump_trials
    ADD CONSTRAINT fk_rails_e6a94debd8 FOREIGN KEY (comment_id) REFERENCES public.workout_comments(id);


--
-- Name: horse_jockey_relationships fk_rails_e6dddc69ab; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_jockey_relationships
    ADD CONSTRAINT fk_rails_e6dddc69ab FOREIGN KEY (jockey_id) REFERENCES public.jockeys(id);


--
-- Name: breedings fk_rails_e841eee8a3; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breedings
    ADD CONSTRAINT fk_rails_e841eee8a3 FOREIGN KEY (slot_id) REFERENCES public.breeding_slots(id);


--
-- Name: race_entries fk_rails_ea1274a9a3; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_entries
    ADD CONSTRAINT fk_rails_ea1274a9a3 FOREIGN KEY (race_id) REFERENCES public.race_schedules(id);


--
-- Name: auctions fk_rails_eb22f53e21; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auctions
    ADD CONSTRAINT fk_rails_eb22f53e21 FOREIGN KEY (auctioneer_id) REFERENCES public.stables(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: horse_appearances fk_rails_edfc2b0987; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horse_appearances
    ADD CONSTRAINT fk_rails_edfc2b0987 FOREIGN KEY (horse_id) REFERENCES public.horses(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: auction_horses fk_rails_ee9966d91f; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auction_horses
    ADD CONSTRAINT fk_rails_ee9966d91f FOREIGN KEY (buyer_id) REFERENCES public.stables(id);


--
-- Name: race_result_horses fk_rails_f05befc048; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_result_horses
    ADD CONSTRAINT fk_rails_f05befc048 FOREIGN KEY (jockey_id) REFERENCES public.jockeys(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: stud_breeders_cup_nominations fk_rails_f402a892ce; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stud_breeders_cup_nominations
    ADD CONSTRAINT fk_rails_f402a892ce FOREIGN KEY (stud_id) REFERENCES public.horses(id);


--
-- Name: workouts fk_rails_f459544cd4; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workouts
    ADD CONSTRAINT fk_rails_f459544cd4 FOREIGN KEY (racetrack_id) REFERENCES public.racetracks(id);


--
-- Name: breeders_series_potential_entries fk_rails_f77770d402; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.breeders_series_potential_entries
    ADD CONSTRAINT fk_rails_f77770d402 FOREIGN KEY (third_race_id) REFERENCES public.race_schedules(id);


--
-- Name: race_entries fk_rails_f7f1d20e77; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.race_entries
    ADD CONSTRAINT fk_rails_f7f1d20e77 FOREIGN KEY (second_jockey_id) REFERENCES public.jockeys(id);


--
-- Name: claims fk_rails_fa191784ea; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.claims
    ADD CONSTRAINT fk_rails_fa191784ea FOREIGN KEY (owner_id) REFERENCES public.stables(id);


--
-- Name: track_season_info fk_rails_fb5ceb49ac; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.track_season_info
    ADD CONSTRAINT fk_rails_fb5ceb49ac FOREIGN KEY (location_id) REFERENCES public.locations(id);


--
-- Name: lease_offers fk_rails_fb816dc261; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lease_offers
    ADD CONSTRAINT fk_rails_fb816dc261 FOREIGN KEY (leaser_id) REFERENCES public.stables(id);


--
-- Name: horses fk_rails_fc5ea1ce34; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.horses
    ADD CONSTRAINT fk_rails_fc5ea1ce34 FOREIGN KEY (dam_id) REFERENCES public.horses(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: workouts fk_rails_fd31a75744; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workouts
    ADD CONSTRAINT fk_rails_fd31a75744 FOREIGN KEY (surface_id) REFERENCES public.track_surfaces(id);


--
-- Name: famous_studs fk_rails_fd68c5f771; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.famous_studs
    ADD CONSTRAINT fk_rails_fd68c5f771 FOREIGN KEY (horse_id) REFERENCES public.horses(id);


--
-- Name: supplemental_breeders_cup_nominations fk_rails_ff44933a12; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplemental_breeders_cup_nominations
    ADD CONSTRAINT fk_rails_ff44933a12 FOREIGN KEY (race_id) REFERENCES public.race_schedules(id);


--
-- PostgreSQL database dump complete
--

SET search_path TO "$user", public;

INSERT INTO "schema_migrations" (version) VALUES
('20261231110407'),
('20261228182226'),
('20261228115704'),
('20261225152300'),
('20261216132607'),
('20261214125953'),
('20261207163010'),
('20261207163009'),
('20261207163008'),
('20261207163007'),
('20261207163006'),
('20261207163005'),
('20261207163004'),
('20261207163003'),
('20261201123951'),
('20261201123828'),
('20261201123827'),
('20261201123826'),
('20261201123825'),
('20261201123824'),
('20261201123823'),
('20261201123822'),
('20261201123821'),
('20261201123820'),
('20261201123819'),
('20261201123818'),
('20261201123817'),
('20261201123816'),
('20261130100559'),
('20261126230922'),
('20261126131939'),
('20261125111418'),
('20261125110349'),
('20261123193237'),
('20261122160125'),
('20261119135219'),
('20261116125145'),
('20261114134339'),
('20261111112728'),
('20261110114445'),
('20261110114422'),
('20261110114356'),
('20261110114332'),
('20261110114308'),
('20261110114242'),
('20261110114209'),
('20261110114143'),
('20261110114119'),
('20261110114052'),
('20261110114027'),
('20261110113952'),
('20261110113354'),
('20261110113308'),
('20261110105030'),
('20261108132522'),
('20261108132501'),
('20261108132421'),
('20261108132359'),
('20261108132340'),
('20261108132317'),
('20261108132246'),
('20261108132225'),
('20261108132204'),
('20261108132141'),
('20261108132105'),
('20261108132020'),
('20261108131955'),
('20261108131916'),
('20261108131156'),
('20261108130646'),
('20261108130604'),
('20261108122957'),
('20261108122916'),
('20261108122835'),
('20261108122757'),
('20261108122705'),
('20261108122611'),
('20261108122538'),
('20261108122504'),
('20261108122255'),
('20261108122229'),
('20261108122134'),
('20261108122052'),
('20261108122004'),
('20261108121816'),
('20261108121655'),
('20261013091239'),
('20260926160431'),
('20260914141247'),
('20260914104930'),
('20260913130307'),
('20260913102741'),
('20260830185319'),
('20260828111041'),
('20260825134338'),
('20260824130833'),
('20260729120341'),
('20260727090249'),
('20260716130624'),
('20260716130623'),
('20260716130228'),
('20260716130227'),
('20260716130226'),
('20260716130225'),
('20260716130224'),
('20260716105645'),
('20260716105548'),
('20260716105517'),
('20260716105440'),
('20260716105409'),
('20260716105337'),
('20260716105254'),
('20260716105213'),
('20260716105134'),
('20260716105058'),
('20260716105015'),
('20260716104941'),
('20260716104830'),
('20260716104745'),
('20260716104622'),
('20260716104534'),
('20260716104502'),
('20260716104350'),
('20260716104303'),
('20260716104224'),
('20260716104153'),
('20260716104122'),
('20260716104050'),
('20260716104010'),
('20260716103942'),
('20260716103911'),
('20260716103837'),
('20260716103759'),
('20260716103717'),
('20260716103627'),
('20260714100328'),
('20260714094801'),
('20260625133719'),
('20260621142418'),
('20260612113902'),
('20260608141919'),
('20260602101413'),
('20260601181959'),
('20260601173020'),
('20260601095103'),
('20260601084836'),
('20260531165429'),
('20260531163615'),
('20260531162540'),
('20260531135542'),
('20260531134544'),
('20260530172847'),
('20260530134221'),
('20260530095338'),
('20260518103821'),
('20260517123647'),
('20260517123608'),
('20260517123515'),
('20260517123433'),
('20260517123343'),
('20260517123302'),
('20260517123217'),
('20260517123124'),
('20260517123025'),
('20260517122925'),
('20260517122104'),
('20260517122010'),
('20260517121825'),
('20260517121708'),
('20260517121616'),
('20260517121514'),
('20260517121408'),
('20260517120224'),
('20260517113234'),
('20260516143932'),
('20260516133825'),
('20260516103608'),
('20260515131341'),
('20260513220159'),
('20260513220053'),
('20260513215929'),
('20260513215812'),
('20260513215027'),
('20260513213812'),
('20260513213351'),
('20260513213002'),
('20260513212614'),
('20260513211229'),
('20260513205628'),
('20260513204701'),
('20260513204140'),
('20260513195621'),
('20260513194525'),
('20260513194148'),
('20260513151509'),
('20260513150147'),
('20260513132046'),
('20260513125047'),
('20260512131127'),
('20260510084502'),
('20260507114639'),
('20260506113524'),
('20260505094849'),
('20260503121327'),
('20260430173832'),
('20260428165655'),
('20260428134126'),
('20260428123259'),
('20260426114022'),
('20260426105032'),
('20260424194935'),
('20260424163019'),
('20260424131517'),
('20260424124133'),
('20260423204443'),
('20260423093916'),
('20260422183538'),
('20260422134246'),
('20260422101647'),
('20260420131740'),
('20260420091346'),
('20260419140607'),
('20260419135647'),
('20260419122356'),
('20260419121539'),
('20260419121213'),
('20260419111419'),
('20260419090039'),
('20260418142600'),
('20260417141626'),
('20260417135842'),
('20260416223107'),
('20260416105850'),
('20260416091719'),
('20260415095724'),
('20260415092857'),
('20260414194536'),
('20260407123640'),
('20260406111816'),
('20260405164943'),
('20260405164448'),
('20260405163236'),
('20260405155703'),
('20260405103608'),
('20260403184144'),
('20260403183905'),
('20260403111453'),
('20260403110015'),
('20260402131223'),
('20260402124137'),
('20260402122124'),
('20260402121036'),
('20260402120124'),
('20260401134429'),
('20260331121235'),
('20260331093159'),
('20260331084954'),
('20260329162434'),
('20260329094106'),
('20260329085637'),
('20260328113608'),
('20260328101055'),
('20260327184438'),
('20260327165832'),
('20260327165812'),
('20260327152034'),
('20260327145652'),
('20260327134139'),
('20260327111538'),
('20260326124925'),
('20260318121037'),
('20260318100704'),
('20260317123610'),
('20260317121603'),
('20260317105713'),
('20260310122751'),
('20260305133154'),
('20260304145944'),
('20260304122904'),
('20260303120921'),
('20260224174254'),
('20260216203416'),
('20260216202905'),
('20260216202506'),
('20260216202110'),
('20260215132429'),
('20260209224800'),
('20260209211310'),
('20260209144047'),
('20260205135545'),
('20260123120534'),
('20260123093229'),
('20260122140512'),
('20260121202130'),
('20260121154836'),
('20260121124511'),
('20260121114008'),
('20260119143652'),
('20260107185127'),
('20260105110324'),
('20251230104641'),
('20251229150423'),
('20251203101405'),
('20251129091043'),
('20251128204314'),
('20251128200158'),
('20251126225534'),
('20251122162900'),
('20251122155624'),
('20251121104735'),
('20251120144348'),
('20251119150441'),
('20251118205558'),
('20251118164459'),
('20251118162700'),
('20251118135018'),
('20251118125017'),
('20251118103702'),
('20251115124230'),
('20251114085550'),
('20251113202832'),
('20251111175717'),
('20251109221006'),
('20251108220626'),
('20251108095210'),
('20251107213855'),
('20251106205042'),
('20251105225706'),
('20251105191035'),
('20251105190103'),
('20251104131317'),
('20251103195539'),
('20251103195523'),
('20251103132832'),
('20251103101559'),
('20251102193414'),
('20251102185333'),
('20251102180612'),
('20251102174639'),
('20251102162634'),
('20251102151433'),
('20251102145553'),
('20251102142852'),
('20251102140614'),
('20251102120401'),
('20251102115205'),
('20251101223740'),
('20251031160653'),
('20251030225629'),
('20251030195925'),
('20251030135303'),
('20251030120315'),
('20251029202531'),
('20251029201112'),
('20251029190419'),
('20251029180307'),
('20251029151606'),
('20251028190559'),
('20251028114109'),
('20251022194854'),
('20251022133524'),
('20251022112251'),
('20251017161018'),
('20251017125321'),
('20251017114946'),
('20251017084750'),
('20251013155516'),
('20251012155939'),
('20251012133537'),
('20251012093408'),
('20251012091923'),
('20251011175308'),
('20251011134245'),
('20251011103916'),
('20251008210419'),
('20251008184823'),
('20251007163508'),
('20251005120538'),
('20251004194127'),
('20251004173409'),
('20250925184704'),
('20250925183807'),
('20250923114259'),
('20250923111108'),
('20250921162540'),
('20250921162539'),
('20250921162538'),
('20250915164511'),
('20240406120656'),
('20240403140532'),
('20240403120623'),
('20230924132918'),
('20230911184526'),
('20230807135058'),
('20230806122728'),
('20230804160856'),
('20220814180246'),
('20220812155732'),
('20220812140110'),
('20220811154600'),
('20220811150618'),
('20220803170759'),
('20220731171155'),
('20220730191849'),
('20220730102044'),
('20220723081447'),
('20220722210749'),
('20220722202326'),
('20220722201433'),
('20220722200044'),
('20220722173334'),
('20220721204945'),
('20220717190341'),
('20220717121209'),
('20220717024945'),
('20220716131503'),
('20220619171138'),
('20220619160549'),
('20220502150518'),
('20220502093637'),
('20220426211810'),
('20220403152231');

