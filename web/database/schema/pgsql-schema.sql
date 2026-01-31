--
-- PostgreSQL database dump
--

\restrict 5qnalOc8544aeE0bPU5I6CBA2s94AmMcMNf1fIHAlbXsX2Ck0Y8y2QjtzltF2b5

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: account_payables; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.account_payables (
    id bigint NOT NULL,
    ap_code character varying(50) NOT NULL,
    supplier_id bigint,
    reference_type character varying(50),
    reference_id bigint,
    total_amount numeric(20,2) NOT NULL,
    paid_amount numeric(20,2) DEFAULT '0'::numeric NOT NULL,
    remaining_amount numeric(20,2) NOT NULL,
    due_date date,
    status character varying(255) DEFAULT 'open'::character varying NOT NULL,
    notes text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    deleted_at timestamp(0) without time zone,
    CONSTRAINT account_payables_status_check CHECK (((status)::text = ANY ((ARRAY['open'::character varying, 'partial'::character varying, 'paid'::character varying, 'overdue'::character varying])::text[])))
);


--
-- Name: account_payables_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.account_payables_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: account_payables_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.account_payables_id_seq OWNED BY public.account_payables.id;


--
-- Name: account_receivables; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.account_receivables (
    id bigint NOT NULL,
    ar_code character varying(50) NOT NULL,
    order_id bigint NOT NULL,
    customer_id bigint,
    total_amount numeric(20,2) NOT NULL,
    paid_amount numeric(20,2) DEFAULT '0'::numeric NOT NULL,
    remaining_amount numeric(20,2) NOT NULL,
    due_date date,
    status character varying(255) DEFAULT 'open'::character varying NOT NULL,
    notes text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    deleted_at timestamp(0) without time zone,
    CONSTRAINT account_receivables_status_check CHECK (((status)::text = ANY ((ARRAY['open'::character varying, 'partial'::character varying, 'paid'::character varying, 'overdue'::character varying, 'written_off'::character varying])::text[])))
);


--
-- Name: account_receivables_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.account_receivables_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: account_receivables_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.account_receivables_id_seq OWNED BY public.account_receivables.id;


--
-- Name: api_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.api_logs (
    id bigint NOT NULL,
    method character varying(10) NOT NULL,
    endpoint character varying(255) NOT NULL,
    status_code integer NOT NULL,
    duration_ms integer NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    request_body text,
    response_body text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: api_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.api_logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: api_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.api_logs_id_seq OWNED BY public.api_logs.id;


--
-- Name: appointments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.appointments (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    customer_id bigint,
    staff_id bigint,
    start_at timestamp(0) without time zone NOT NULL,
    end_at timestamp(0) without time zone,
    type character varying(255) DEFAULT 'meeting'::character varying NOT NULL,
    status character varying(255) DEFAULT 'scheduled'::character varying NOT NULL,
    location character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: appointments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.appointments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: appointments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.appointments_id_seq OWNED BY public.appointments.id;


--
-- Name: articles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.articles (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    slug character varying(255) NOT NULL,
    thumbnail character varying(255),
    content text,
    published_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: articles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.articles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: articles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.articles_id_seq OWNED BY public.articles.id;


--
-- Name: attendances; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attendances (
    id bigint NOT NULL,
    employee_id bigint NOT NULL,
    date date NOT NULL,
    check_in time(0) without time zone,
    check_out time(0) without time zone,
    status character varying(255) DEFAULT 'present'::character varying NOT NULL,
    notes text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: attendances_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.attendances_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: attendances_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.attendances_id_seq OWNED BY public.attendances.id;


--
-- Name: attribution_touchpoints; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attribution_touchpoints (
    id bigint NOT NULL,
    user_id bigint,
    session_id character varying(100) NOT NULL,
    order_id bigint,
    source character varying(100),
    medium character varying(100),
    campaign character varying(255),
    content character varying(255),
    term character varying(255),
    touchpoint_position character varying(255),
    position_order integer DEFAULT 0 NOT NULL,
    revenue_attributed numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    attribution_model character varying(50),
    referrer_url character varying(500),
    landing_page character varying(500),
    device_type character varying(50),
    occurred_at timestamp(0) without time zone NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT attribution_touchpoints_touchpoint_position_check CHECK (((touchpoint_position)::text = ANY ((ARRAY['first'::character varying, 'middle'::character varying, 'last'::character varying])::text[])))
);


--
-- Name: COLUMN attribution_touchpoints.attribution_model; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.attribution_touchpoints.attribution_model IS 'last_click, first_click, linear, etc';


--
-- Name: attribution_touchpoints_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.attribution_touchpoints_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: attribution_touchpoints_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.attribution_touchpoints_id_seq OWNED BY public.attribution_touchpoints.id;


--
-- Name: audit_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.audit_logs (
    id bigint NOT NULL,
    user_id bigint,
    user_name character varying(100),
    action character varying(50) NOT NULL,
    module character varying(50) NOT NULL,
    model_type character varying(100),
    model_id bigint,
    old_values text,
    new_values text,
    changes text,
    ip_address character varying(45),
    user_agent text,
    url character varying(500),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: COLUMN audit_logs.action; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.audit_logs.action IS 'create, update, delete, login, logout';


--
-- Name: COLUMN audit_logs.module; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.audit_logs.module IS 'products, orders, users, etc';


--
-- Name: COLUMN audit_logs.old_values; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.audit_logs.old_values IS 'JSON';


--
-- Name: COLUMN audit_logs.new_values; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.audit_logs.new_values IS 'JSON';


--
-- Name: COLUMN audit_logs.changes; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.audit_logs.changes IS 'Diff of changes (JSON)';


--
-- Name: audit_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.audit_logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: audit_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.audit_logs_id_seq OWNED BY public.audit_logs.id;


--
-- Name: batches; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.batches (
    id bigint NOT NULL,
    batch_code character varying(50) NOT NULL,
    product_id bigint NOT NULL,
    warehouse_id bigint,
    supplier_id bigint,
    quantity integer DEFAULT 0 NOT NULL,
    remaining_quantity integer DEFAULT 0 NOT NULL,
    unit_cost numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    manufacturing_date date,
    expiry_date date,
    status character varying(255) DEFAULT 'available'::character varying NOT NULL,
    notes text,
    created_by bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    deleted_at timestamp(0) without time zone,
    CONSTRAINT batches_status_check CHECK (((status)::text = ANY ((ARRAY['available'::character varying, 'reserved'::character varying, 'expired'::character varying, 'depleted'::character varying])::text[])))
);


--
-- Name: COLUMN batches.batch_code; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.batches.batch_code IS 'Mã lô hàng';


--
-- Name: COLUMN batches.quantity; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.batches.quantity IS 'Số lượng ban đầu';


--
-- Name: COLUMN batches.remaining_quantity; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.batches.remaining_quantity IS 'Số lượng còn lại';


--
-- Name: COLUMN batches.unit_cost; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.batches.unit_cost IS 'Giá vốn đơn vị';


--
-- Name: COLUMN batches.manufacturing_date; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.batches.manufacturing_date IS 'Ngày sản xuất';


--
-- Name: COLUMN batches.expiry_date; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.batches.expiry_date IS 'Hạn sử dụng';


--
-- Name: batches_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.batches_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: batches_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.batches_id_seq OWNED BY public.batches.id;


--
-- Name: cache; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration integer NOT NULL
);


--
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration integer NOT NULL
);


--
-- Name: cart_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cart_items (
    id bigint NOT NULL,
    cart_id bigint NOT NULL,
    product_id bigint NOT NULL,
    product_variant_id bigint,
    qty integer NOT NULL,
    price bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: cart_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cart_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cart_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cart_items_id_seq OWNED BY public.cart_items.id;


--
-- Name: carts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.carts (
    id bigint NOT NULL,
    user_id bigint,
    session_id character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: carts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.carts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: carts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.carts_id_seq OWNED BY public.carts.id;


--
-- Name: categories; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.categories (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    slug character varying(255) NOT NULL,
    parent_id bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    is_active boolean DEFAULT true NOT NULL,
    image character varying(255)
);


--
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.categories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- Name: cod_reconciliation_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cod_reconciliation_items (
    id bigint NOT NULL,
    reconciliation_id bigint NOT NULL,
    order_id bigint NOT NULL,
    tracking_number character varying(100),
    order_amount numeric(15,2) NOT NULL,
    cod_amount numeric(15,2),
    difference numeric(15,2),
    status character varying(255) DEFAULT 'pending'::character varying NOT NULL,
    notes text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT cod_reconciliation_items_status_check CHECK (((status)::text = ANY ((ARRAY['pending'::character varying, 'matched'::character varying, 'discrepancy'::character varying, 'resolved'::character varying])::text[])))
);


--
-- Name: COLUMN cod_reconciliation_items.cod_amount; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cod_reconciliation_items.cod_amount IS 'Số tiền COD từ carrier';


--
-- Name: cod_reconciliation_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cod_reconciliation_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cod_reconciliation_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cod_reconciliation_items_id_seq OWNED BY public.cod_reconciliation_items.id;


--
-- Name: cod_reconciliations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cod_reconciliations (
    id bigint NOT NULL,
    reconciliation_code character varying(50) NOT NULL,
    carrier_name character varying(100) NOT NULL,
    reconciliation_date date NOT NULL,
    period_from date NOT NULL,
    period_to date NOT NULL,
    total_orders integer DEFAULT 0 NOT NULL,
    expected_amount numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    received_amount numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    difference numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    shipping_fee numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    cod_fee numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    status character varying(255) DEFAULT 'pending'::character varying NOT NULL,
    notes text,
    created_by bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    deleted_at timestamp(0) without time zone,
    CONSTRAINT cod_reconciliations_status_check CHECK (((status)::text = ANY ((ARRAY['pending'::character varying, 'matched'::character varying, 'discrepancy'::character varying, 'resolved'::character varying])::text[])))
);


--
-- Name: COLUMN cod_reconciliations.carrier_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cod_reconciliations.carrier_name IS 'Tên đơn vị vận chuyển';


--
-- Name: COLUMN cod_reconciliations.expected_amount; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cod_reconciliations.expected_amount IS 'Số tiền kỳ vọng';


--
-- Name: COLUMN cod_reconciliations.received_amount; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cod_reconciliations.received_amount IS 'Số tiền thực nhận';


--
-- Name: COLUMN cod_reconciliations.difference; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cod_reconciliations.difference IS 'Chênh lệch';


--
-- Name: COLUMN cod_reconciliations.shipping_fee; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cod_reconciliations.shipping_fee IS 'Phí vận chuyển';


--
-- Name: COLUMN cod_reconciliations.cod_fee; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cod_reconciliations.cod_fee IS 'Phí COD';


--
-- Name: cod_reconciliations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cod_reconciliations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cod_reconciliations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cod_reconciliations_id_seq OWNED BY public.cod_reconciliations.id;


--
-- Name: content_translations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.content_translations (
    id bigint NOT NULL,
    translatable_type character varying(255) NOT NULL,
    translatable_id bigint NOT NULL,
    field character varying(255) NOT NULL,
    locale character varying(10) NOT NULL,
    value text NOT NULL,
    is_auto_translated boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: content_translations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.content_translations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: content_translations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.content_translations_id_seq OWNED BY public.content_translations.id;


--
-- Name: conversation_user; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.conversation_user (
    conversation_id bigint NOT NULL,
    user_id bigint NOT NULL,
    role character varying(255) DEFAULT 'member'::character varying NOT NULL,
    last_read_at timestamp(0) without time zone,
    is_muted boolean DEFAULT false NOT NULL,
    is_pinned boolean DEFAULT false NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    read_receipts_enabled boolean DEFAULT true NOT NULL,
    last_read_message_id bigint,
    CONSTRAINT conversation_user_role_check CHECK (((role)::text = ANY ((ARRAY['member'::character varying, 'admin'::character varying])::text[])))
);


--
-- Name: conversations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.conversations (
    id bigint NOT NULL,
    name character varying(100),
    type character varying(255) DEFAULT 'private'::character varying NOT NULL,
    avatar character varying(255),
    created_by bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    metadata json,
    messaging_permissions character varying(255) DEFAULT 'all'::character varying NOT NULL,
    disappearing_messages_ttl integer,
    CONSTRAINT conversations_type_check CHECK (((type)::text = ANY ((ARRAY['private'::character varying, 'group'::character varying])::text[])))
);


--
-- Name: conversations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.conversations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: conversations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.conversations_id_seq OWNED BY public.conversations.id;


--
-- Name: coupon_generation_batches; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.coupon_generation_batches (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    prefix character varying(20) NOT NULL,
    quantity integer NOT NULL,
    generated_count integer DEFAULT 0 NOT NULL,
    template json NOT NULL,
    generated_by bigint,
    generated_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: COLUMN coupon_generation_batches.template; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.coupon_generation_batches.template IS 'Coupon template settings';


--
-- Name: coupon_generation_batches_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.coupon_generation_batches_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: coupon_generation_batches_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.coupon_generation_batches_id_seq OWNED BY public.coupon_generation_batches.id;


--
-- Name: coupon_usages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.coupon_usages (
    id bigint NOT NULL,
    coupon_id bigint NOT NULL,
    user_id bigint NOT NULL,
    order_id bigint,
    order_amount numeric(15,2) NOT NULL,
    discount_amount numeric(15,2) NOT NULL,
    used_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: coupon_usages_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.coupon_usages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: coupon_usages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.coupon_usages_id_seq OWNED BY public.coupon_usages.id;


--
-- Name: coupons; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.coupons (
    id bigint NOT NULL,
    code character varying(50) NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    type character varying(255) DEFAULT 'percentage'::character varying NOT NULL,
    value numeric(15,2) NOT NULL,
    min_purchase_amount numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    max_discount_amount numeric(15,2),
    usage_limit_total integer,
    usage_limit_per_user integer,
    usage_limit_per_day integer,
    usage_count integer DEFAULT 0 NOT NULL,
    applicable_products json,
    applicable_categories json,
    applicable_segments json,
    excluded_products json,
    bxgy_buy_quantity integer,
    bxgy_get_quantity integer,
    bxgy_get_products json,
    stackable boolean DEFAULT false NOT NULL,
    auto_apply boolean DEFAULT false NOT NULL,
    first_order_only boolean DEFAULT false NOT NULL,
    valid_from timestamp(0) without time zone,
    valid_to timestamp(0) without time zone,
    created_by bigint,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    deleted_at timestamp(0) without time zone,
    CONSTRAINT coupons_type_check CHECK (((type)::text = ANY ((ARRAY['percentage'::character varying, 'fixed'::character varying, 'bxgy'::character varying, 'free_shipping'::character varying])::text[])))
);


--
-- Name: COLUMN coupons.value; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.coupons.value IS '% or fixed amount';


--
-- Name: COLUMN coupons.max_discount_amount; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.coupons.max_discount_amount IS 'Max discount for percentage type';


--
-- Name: COLUMN coupons.usage_limit_total; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.coupons.usage_limit_total IS 'Total usage limit';


--
-- Name: COLUMN coupons.usage_limit_per_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.coupons.usage_limit_per_user IS 'Per user limit';


--
-- Name: COLUMN coupons.usage_limit_per_day; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.coupons.usage_limit_per_day IS 'Per day limit';


--
-- Name: COLUMN coupons.applicable_products; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.coupons.applicable_products IS 'Product IDs';


--
-- Name: COLUMN coupons.applicable_categories; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.coupons.applicable_categories IS 'Category IDs';


--
-- Name: COLUMN coupons.applicable_segments; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.coupons.applicable_segments IS 'Segment IDs';


--
-- Name: COLUMN coupons.stackable; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.coupons.stackable IS 'Can combine with other coupons';


--
-- Name: COLUMN coupons.auto_apply; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.coupons.auto_apply IS 'Auto apply if conditions met';


--
-- Name: coupons_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.coupons_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: coupons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.coupons_id_seq OWNED BY public.coupons.id;


--
-- Name: customer_memberships; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.customer_memberships (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    tier_id bigint NOT NULL,
    total_spent numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    total_orders integer DEFAULT 0 NOT NULL,
    tier_achieved_at date,
    tier_expires_at date,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: customer_memberships_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.customer_memberships_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: customer_memberships_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.customer_memberships_id_seq OWNED BY public.customer_memberships.id;


--
-- Name: customer_points; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.customer_points (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    available_points integer DEFAULT 0 NOT NULL,
    used_points integer DEFAULT 0 NOT NULL,
    expired_points integer DEFAULT 0 NOT NULL,
    total_earned integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: customer_points_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.customer_points_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: customer_points_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.customer_points_id_seq OWNED BY public.customer_points.id;


--
-- Name: customer_segments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.customer_segments (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    type character varying(255) DEFAULT 'dynamic'::character varying NOT NULL,
    conditions json,
    customer_count integer DEFAULT 0 NOT NULL,
    color character varying(20),
    icon character varying(50),
    created_by bigint,
    is_active boolean DEFAULT true NOT NULL,
    last_calculated_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT customer_segments_type_check CHECK (((type)::text = ANY ((ARRAY['static'::character varying, 'dynamic'::character varying])::text[])))
);


--
-- Name: COLUMN customer_segments.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.customer_segments.type IS 'Static = manual add, Dynamic = auto by conditions';


--
-- Name: COLUMN customer_segments.conditions; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.customer_segments.conditions IS 'Query conditions for dynamic segments';


--
-- Name: COLUMN customer_segments.color; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.customer_segments.color IS 'Display color';


--
-- Name: customer_segments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.customer_segments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: customer_segments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.customer_segments_id_seq OWNED BY public.customer_segments.id;


--
-- Name: customer_value_tracking; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.customer_value_tracking (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    first_order_date date,
    last_order_date date,
    total_orders integer DEFAULT 0 NOT NULL,
    total_spent numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    average_order_value numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    days_since_first_order integer DEFAULT 0 NOT NULL,
    days_since_last_order integer DEFAULT 0 NOT NULL,
    purchase_frequency numeric(10,2) DEFAULT '0'::numeric NOT NULL,
    clv_actual numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    clv_predicted numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    is_churned boolean DEFAULT false NOT NULL,
    churn_probability numeric(5,2) DEFAULT '0'::numeric NOT NULL,
    acquisition_source character varying(100),
    acquisition_cost numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    last_calculated_at timestamp(0) without time zone NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: COLUMN customer_value_tracking.purchase_frequency; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.customer_value_tracking.purchase_frequency IS 'Orders per month';


--
-- Name: COLUMN customer_value_tracking.clv_actual; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.customer_value_tracking.clv_actual IS 'Actual Customer Lifetime Value';


--
-- Name: COLUMN customer_value_tracking.clv_predicted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.customer_value_tracking.clv_predicted IS 'Predicted CLV';


--
-- Name: COLUMN customer_value_tracking.churn_probability; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.customer_value_tracking.churn_probability IS '%';


--
-- Name: customer_value_tracking_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.customer_value_tracking_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: customer_value_tracking_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.customer_value_tracking_id_seq OWNED BY public.customer_value_tracking.id;


--
-- Name: debt_payments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.debt_payments (
    id bigint NOT NULL,
    debt_type character varying(255) NOT NULL,
    debt_id bigint NOT NULL,
    finance_transaction_id bigint,
    amount numeric(20,2) NOT NULL,
    payment_date date NOT NULL,
    payment_method character varying(50),
    notes text,
    created_by bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT debt_payments_debt_type_check CHECK (((debt_type)::text = ANY ((ARRAY['ar'::character varying, 'ap'::character varying])::text[])))
);


--
-- Name: debt_payments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.debt_payments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: debt_payments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.debt_payments_id_seq OWNED BY public.debt_payments.id;


--
-- Name: email_campaigns; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.email_campaigns (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    subject character varying(255) NOT NULL,
    content_html text NOT NULL,
    status character varying(255) DEFAULT 'draft'::character varying NOT NULL,
    recipients json,
    scheduled_at timestamp(0) without time zone,
    sent_at timestamp(0) without time zone,
    stats json,
    user_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: email_campaigns_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.email_campaigns_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: email_campaigns_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.email_campaigns_id_seq OWNED BY public.email_campaigns.id;


--
-- Name: email_templates; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.email_templates (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    code character varying(50) NOT NULL,
    subject character varying(255) NOT NULL,
    body text NOT NULL,
    type character varying(255) NOT NULL,
    variables text,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT email_templates_type_check CHECK (((type)::text = ANY ((ARRAY['email'::character varying, 'sms'::character varying])::text[])))
);


--
-- Name: COLUMN email_templates.variables; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.email_templates.variables IS 'Available variables (JSON)';


--
-- Name: email_templates_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.email_templates_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: email_templates_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.email_templates_id_seq OWNED BY public.email_templates.id;


--
-- Name: employee_kpis; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_kpis (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    period_start date NOT NULL,
    period_end date NOT NULL,
    period_type character varying(255) DEFAULT 'monthly'::character varying NOT NULL,
    total_orders integer DEFAULT 0 NOT NULL,
    total_revenue numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    confirmed_orders integer DEFAULT 0 NOT NULL,
    cancelled_orders integer DEFAULT 0 NOT NULL,
    confirmation_rate numeric(5,2) DEFAULT '0'::numeric NOT NULL,
    total_returns integer DEFAULT 0 NOT NULL,
    return_rate numeric(5,2) DEFAULT '0'::numeric NOT NULL,
    avg_processing_time_minutes integer DEFAULT 0 NOT NULL,
    customer_complaints integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT employee_kpis_period_type_check CHECK (((period_type)::text = ANY ((ARRAY['daily'::character varying, 'weekly'::character varying, 'monthly'::character varying])::text[])))
);


--
-- Name: COLUMN employee_kpis.confirmation_rate; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.employee_kpis.confirmation_rate IS '%';


--
-- Name: COLUMN employee_kpis.return_rate; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.employee_kpis.return_rate IS '%';


--
-- Name: employee_kpis_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.employee_kpis_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: employee_kpis_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.employee_kpis_id_seq OWNED BY public.employee_kpis.id;


--
-- Name: employees; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employees (
    id bigint NOT NULL,
    user_id bigint,
    employee_code character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    email character varying(255),
    phone character varying(255),
    department character varying(255),
    "position" character varying(255),
    join_date date,
    base_salary numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    status character varying(255) DEFAULT 'active'::character varying NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT employees_status_check CHECK (((status)::text = ANY ((ARRAY['active'::character varying, 'inactive'::character varying, 'on_leave'::character varying])::text[])))
);


--
-- Name: employees_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.employees_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: employees_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.employees_id_seq OWNED BY public.employees.id;


--
-- Name: expense_categories; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.expense_categories (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    code character varying(50) NOT NULL,
    type character varying(255) DEFAULT 'expense'::character varying NOT NULL,
    description text,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT expense_categories_type_check CHECK (((type)::text = ANY ((ARRAY['expense'::character varying, 'income'::character varying])::text[])))
);


--
-- Name: expense_categories_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.expense_categories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: expense_categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.expense_categories_id_seq OWNED BY public.expense_categories.id;


--
-- Name: expenses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.expenses (
    id bigint NOT NULL,
    expense_code character varying(50) NOT NULL,
    category_id bigint NOT NULL,
    warehouse_id bigint,
    type character varying(255) DEFAULT 'expense'::character varying NOT NULL,
    amount numeric(15,2) NOT NULL,
    expense_date date NOT NULL,
    payment_method character varying(50),
    reference_number character varying(100),
    description text,
    attachment character varying(255),
    is_recurring boolean DEFAULT false NOT NULL,
    recurring_period character varying(255),
    created_by bigint,
    approved_by bigint,
    status character varying(255) DEFAULT 'approved'::character varying NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    deleted_at timestamp(0) without time zone,
    CONSTRAINT expenses_recurring_period_check CHECK (((recurring_period)::text = ANY ((ARRAY['daily'::character varying, 'weekly'::character varying, 'monthly'::character varying, 'yearly'::character varying])::text[]))),
    CONSTRAINT expenses_status_check CHECK (((status)::text = ANY ((ARRAY['pending'::character varying, 'approved'::character varying, 'rejected'::character varying])::text[]))),
    CONSTRAINT expenses_type_check CHECK (((type)::text = ANY ((ARRAY['expense'::character varying, 'income'::character varying])::text[])))
);


--
-- Name: COLUMN expenses.payment_method; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.expenses.payment_method IS 'cash, bank, etc';


--
-- Name: COLUMN expenses.reference_number; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.expenses.reference_number IS 'Số hóa đơn, chứng từ';


--
-- Name: COLUMN expenses.attachment; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.expenses.attachment IS 'File đính kèm';


--
-- Name: expenses_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.expenses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: expenses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.expenses_id_seq OWNED BY public.expenses.id;


--
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.failed_jobs (
    id bigint NOT NULL,
    uuid character varying(255) NOT NULL,
    connection text NOT NULL,
    queue text NOT NULL,
    payload text NOT NULL,
    exception text NOT NULL,
    failed_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- Name: finance_transactions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.finance_transactions (
    id bigint NOT NULL,
    transaction_code character varying(50) NOT NULL,
    fund_id bigint NOT NULL,
    type character varying(255) NOT NULL,
    amount numeric(20,2) NOT NULL,
    balance_before numeric(20,2) NOT NULL,
    balance_after numeric(20,2) NOT NULL,
    transaction_date date NOT NULL,
    reference_type character varying(50),
    reference_id bigint,
    category_id bigint,
    description text,
    payment_method character varying(50),
    created_by bigint,
    approved_by bigint,
    status character varying(255) DEFAULT 'approved'::character varying NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    deleted_at timestamp(0) without time zone,
    warehouse_id bigint,
    attachment character varying(255),
    is_recurring boolean DEFAULT false NOT NULL,
    recurring_period character varying(255),
    reference_number character varying(100),
    CONSTRAINT finance_transactions_recurring_period_check CHECK (((recurring_period)::text = ANY ((ARRAY['daily'::character varying, 'weekly'::character varying, 'monthly'::character varying, 'yearly'::character varying])::text[]))),
    CONSTRAINT finance_transactions_status_check CHECK (((status)::text = ANY ((ARRAY['pending'::character varying, 'approved'::character varying, 'rejected'::character varying])::text[]))),
    CONSTRAINT finance_transactions_type_check CHECK (((type)::text = ANY ((ARRAY['receipt'::character varying, 'payment'::character varying])::text[])))
);


--
-- Name: COLUMN finance_transactions.attachment; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.finance_transactions.attachment IS 'File đính kèm';


--
-- Name: COLUMN finance_transactions.reference_number; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.finance_transactions.reference_number IS 'Số hóa đơn, chứng từ bên ngoài';


--
-- Name: finance_transactions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.finance_transactions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: finance_transactions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.finance_transactions_id_seq OWNED BY public.finance_transactions.id;


--
-- Name: friendships; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.friendships (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    friend_id bigint NOT NULL,
    status character varying(255) DEFAULT 'pending'::character varying NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT friendships_status_check CHECK (((status)::text = ANY ((ARRAY['pending'::character varying, 'accepted'::character varying, 'blocked'::character varying])::text[])))
);


--
-- Name: friendships_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.friendships_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: friendships_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.friendships_id_seq OWNED BY public.friendships.id;


--
-- Name: funds; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.funds (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    code character varying(50) NOT NULL,
    type character varying(255) DEFAULT 'cash'::character varying NOT NULL,
    balance numeric(20,2) DEFAULT '0'::numeric NOT NULL,
    initial_balance numeric(20,2) DEFAULT '0'::numeric NOT NULL,
    bank_name character varying(100),
    bank_account character varying(50),
    is_default boolean DEFAULT false NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT funds_type_check CHECK (((type)::text = ANY ((ARRAY['cash'::character varying, 'bank'::character varying, 'other'::character varying])::text[])))
);


--
-- Name: funds_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.funds_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: funds_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.funds_id_seq OWNED BY public.funds.id;


--
-- Name: guest_chat_sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.guest_chat_sessions (
    id bigint NOT NULL,
    session_token character varying(64) NOT NULL,
    guest_name character varying(255) NOT NULL,
    guest_contact character varying(255) NOT NULL,
    contact_type character varying(255) DEFAULT 'email'::character varying NOT NULL,
    conversation_id bigint NOT NULL,
    assigned_staff_id bigint,
    status character varying(255) DEFAULT 'active'::character varying NOT NULL,
    last_activity_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT guest_chat_sessions_contact_type_check CHECK (((contact_type)::text = ANY ((ARRAY['email'::character varying, 'phone'::character varying])::text[]))),
    CONSTRAINT guest_chat_sessions_status_check CHECK (((status)::text = ANY ((ARRAY['active'::character varying, 'closed'::character varying])::text[])))
);


--
-- Name: guest_chat_sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.guest_chat_sessions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: guest_chat_sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.guest_chat_sessions_id_seq OWNED BY public.guest_chat_sessions.id;


--
-- Name: inbound_batch_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.inbound_batch_items (
    id bigint NOT NULL,
    inbound_batch_id bigint NOT NULL,
    product_id bigint NOT NULL,
    product_variant_id bigint,
    quantity_received integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: inbound_batch_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.inbound_batch_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: inbound_batch_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.inbound_batch_items_id_seq OWNED BY public.inbound_batch_items.id;


--
-- Name: inbound_batches; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.inbound_batches (
    id bigint NOT NULL,
    batch_number character varying(255) NOT NULL,
    warehouse_id bigint NOT NULL,
    supplier_id bigint NOT NULL,
    created_by bigint NOT NULL,
    status character varying(255) DEFAULT 'pending'::character varying NOT NULL,
    received_date date,
    notes text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT inbound_batches_status_check CHECK (((status)::text = ANY ((ARRAY['pending'::character varying, 'received'::character varying, 'qc_in_progress'::character varying, 'qc_completed'::character varying, 'completed'::character varying, 'cancelled'::character varying])::text[])))
);


--
-- Name: inbound_batches_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.inbound_batches_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: inbound_batches_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.inbound_batches_id_seq OWNED BY public.inbound_batches.id;


--
-- Name: internal_transfer_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.internal_transfer_items (
    id bigint NOT NULL,
    transfer_id bigint NOT NULL,
    product_id bigint NOT NULL,
    batch_id bigint,
    quantity integer NOT NULL,
    received_quantity integer,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: internal_transfer_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.internal_transfer_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: internal_transfer_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.internal_transfer_items_id_seq OWNED BY public.internal_transfer_items.id;


--
-- Name: internal_transfers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.internal_transfers (
    id bigint NOT NULL,
    transfer_code character varying(50) NOT NULL,
    from_warehouse_id bigint NOT NULL,
    to_warehouse_id bigint NOT NULL,
    status character varying(255) DEFAULT 'draft'::character varying NOT NULL,
    shipped_at timestamp(0) without time zone,
    received_at timestamp(0) without time zone,
    notes text,
    created_by bigint,
    shipped_by bigint,
    received_by bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    deleted_at timestamp(0) without time zone,
    CONSTRAINT internal_transfers_status_check CHECK (((status)::text = ANY ((ARRAY['draft'::character varying, 'pending'::character varying, 'in_transit'::character varying, 'received'::character varying, 'cancelled'::character varying])::text[])))
);


--
-- Name: internal_transfers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.internal_transfers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: internal_transfers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.internal_transfers_id_seq OWNED BY public.internal_transfers.id;


--
-- Name: inventory_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.inventory_logs (
    id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    product_id bigint NOT NULL,
    product_variant_id bigint,
    quantity integer NOT NULL,
    reference_type character varying(255),
    reference_id bigint,
    note character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    user_id bigint,
    inbound_batch_id bigint,
    quality_check_id bigint,
    quantity_before integer DEFAULT 0 NOT NULL,
    quantity_after integer DEFAULT 0 NOT NULL,
    reason character varying(255),
    movement_type character varying(20) DEFAULT 'inbound'::character varying,
    CONSTRAINT inventory_logs_movement_type_check CHECK (((movement_type)::text = ANY ((ARRAY['inbound'::character varying, 'qc_pass'::character varying, 'qc_fail'::character varying, 'outbound'::character varying, 'adjust'::character varying, 'return'::character varying])::text[])))
);


--
-- Name: inventory_settings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.inventory_settings (
    id bigint NOT NULL,
    product_id bigint NOT NULL,
    warehouse_id bigint,
    min_quantity integer DEFAULT 0 NOT NULL,
    max_quantity integer DEFAULT 0 NOT NULL,
    reorder_quantity integer DEFAULT 0 NOT NULL,
    auto_create_purchase_request boolean DEFAULT false NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: COLUMN inventory_settings.min_quantity; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.inventory_settings.min_quantity IS 'Ngưỡng tồn kho tối thiểu';


--
-- Name: COLUMN inventory_settings.max_quantity; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.inventory_settings.max_quantity IS 'Ngưỡng tồn kho tối đa';


--
-- Name: COLUMN inventory_settings.reorder_quantity; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.inventory_settings.reorder_quantity IS 'Số lượng đề xuất nhập';


--
-- Name: inventory_settings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.inventory_settings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: inventory_settings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.inventory_settings_id_seq OWNED BY public.inventory_settings.id;


--
-- Name: job_batches; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.job_batches (
    id character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    total_jobs integer NOT NULL,
    pending_jobs integer NOT NULL,
    failed_jobs integer NOT NULL,
    failed_job_ids text NOT NULL,
    options text,
    cancelled_at integer,
    created_at integer NOT NULL,
    finished_at integer
);


--
-- Name: jobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.jobs (
    id bigint NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    attempts smallint NOT NULL,
    reserved_at integer,
    available_at integer NOT NULL,
    created_at integer NOT NULL
);


--
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- Name: languages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.languages (
    id bigint NOT NULL,
    code character varying(10) NOT NULL,
    name character varying(255) NOT NULL,
    native_name character varying(255) NOT NULL,
    flag character varying(10),
    is_active boolean DEFAULT true NOT NULL,
    is_default boolean DEFAULT false NOT NULL,
    sort_order integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    deleted_at timestamp(0) without time zone
);


--
-- Name: languages_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.languages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: languages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.languages_id_seq OWNED BY public.languages.id;


--
-- Name: lead_activities; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lead_activities (
    id bigint NOT NULL,
    lead_id bigint NOT NULL,
    type character varying(255) NOT NULL,
    description text,
    metadata json,
    created_by bigint,
    created_at timestamp(0) without time zone NOT NULL,
    CONSTRAINT lead_activities_type_check CHECK (((type)::text = ANY ((ARRAY['email_sent'::character varying, 'email_opened'::character varying, 'email_clicked'::character varying, 'call_made'::character varying, 'call_received'::character varying, 'meeting_scheduled'::character varying, 'meeting_completed'::character varying, 'note_added'::character varying, 'status_changed'::character varying, 'score_changed'::character varying, 'sms_sent'::character varying, 'form_filled'::character varying, 'page_visited'::character varying])::text[])))
);


--
-- Name: lead_activities_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.lead_activities_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: lead_activities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.lead_activities_id_seq OWNED BY public.lead_activities.id;


--
-- Name: lead_score_histories; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lead_score_histories (
    id bigint NOT NULL,
    lead_id bigint NOT NULL,
    score_before integer NOT NULL,
    score_after integer NOT NULL,
    score_change integer NOT NULL,
    reason character varying(255) NOT NULL,
    changed_at timestamp(0) without time zone NOT NULL
);


--
-- Name: lead_score_histories_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.lead_score_histories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: lead_score_histories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.lead_score_histories_id_seq OWNED BY public.lead_score_histories.id;


--
-- Name: leads; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.leads (
    id bigint NOT NULL,
    full_name character varying(100) NOT NULL,
    email character varying(100),
    phone character varying(20),
    company character varying(100),
    source character varying(255) DEFAULT 'website'::character varying NOT NULL,
    source_detail character varying(255),
    score integer DEFAULT 0 NOT NULL,
    status character varying(255) DEFAULT 'new'::character varying NOT NULL,
    temperature character varying(255) DEFAULT 'cold'::character varying NOT NULL,
    assigned_to bigint,
    assigned_at timestamp(0) without time zone,
    converted_user_id bigint,
    converted_order_id bigint,
    converted_at timestamp(0) without time zone,
    last_contacted_at timestamp(0) without time zone,
    expected_close_date date,
    estimated_value numeric(15,2),
    metadata json,
    notes text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    deleted_at timestamp(0) without time zone,
    CONSTRAINT leads_source_check CHECK (((source)::text = ANY ((ARRAY['website'::character varying, 'facebook'::character varying, 'google'::character varying, 'instagram'::character varying, 'tiktok'::character varying, 'referral'::character varying, 'event'::character varying, 'cold_call'::character varying, 'landing_page'::character varying, 'other'::character varying])::text[]))),
    CONSTRAINT leads_status_check CHECK (((status)::text = ANY ((ARRAY['new'::character varying, 'contacted'::character varying, 'qualified'::character varying, 'proposal'::character varying, 'negotiation'::character varying, 'converted'::character varying, 'lost'::character varying, 'disqualified'::character varying])::text[]))),
    CONSTRAINT leads_temperature_check CHECK (((temperature)::text = ANY ((ARRAY['cold'::character varying, 'warm'::character varying, 'hot'::character varying])::text[])))
);


--
-- Name: COLUMN leads.source_detail; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.leads.source_detail IS 'Campaign name, referrer name, etc';


--
-- Name: COLUMN leads.score; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.leads.score IS 'Lead score 0-100';


--
-- Name: leads_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.leads_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: leads_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.leads_id_seq OWNED BY public.leads.id;


--
-- Name: loyalty_accounts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.loyalty_accounts (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    points bigint DEFAULT '0'::bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: loyalty_accounts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.loyalty_accounts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: loyalty_accounts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.loyalty_accounts_id_seq OWNED BY public.loyalty_accounts.id;


--
-- Name: loyalty_transactions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.loyalty_transactions (
    id bigint NOT NULL,
    loyalty_account_id bigint NOT NULL,
    points bigint NOT NULL,
    type character varying(255) NOT NULL,
    reference_type character varying(255),
    reference_id bigint,
    note character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: loyalty_transactions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.loyalty_transactions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: loyalty_transactions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.loyalty_transactions_id_seq OWNED BY public.loyalty_transactions.id;


--
-- Name: marketing_automations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.marketing_automations (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    trigger_type character varying(255) NOT NULL,
    delay_days integer DEFAULT 0 NOT NULL,
    delay_hours integer DEFAULT 0 NOT NULL,
    action_type character varying(255) NOT NULL,
    email_template_id bigint,
    conditions text,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT marketing_automations_action_type_check CHECK (((action_type)::text = ANY ((ARRAY['email'::character varying, 'sms'::character varying, 'notification'::character varying, 'coupon'::character varying])::text[]))),
    CONSTRAINT marketing_automations_trigger_type_check CHECK (((trigger_type)::text = ANY ((ARRAY['order_placed'::character varying, 'order_shipped'::character varying, 'order_delivered'::character varying, 'cart_abandoned'::character varying, 'inactive_customer'::character varying, 'birthday'::character varying, 'tier_upgraded'::character varying, 'custom'::character varying])::text[])))
);


--
-- Name: COLUMN marketing_automations.delay_days; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.marketing_automations.delay_days IS 'Delay sau trigger';


--
-- Name: COLUMN marketing_automations.conditions; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.marketing_automations.conditions IS 'JSON conditions';


--
-- Name: marketing_automations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.marketing_automations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: marketing_automations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.marketing_automations_id_seq OWNED BY public.marketing_automations.id;


--
-- Name: marketing_kpis; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.marketing_kpis (
    id bigint NOT NULL,
    date date NOT NULL,
    channel character varying(255) DEFAULT 'all'::character varying NOT NULL,
    campaign_id bigint,
    total_sends integer DEFAULT 0 NOT NULL,
    total_deliveries integer DEFAULT 0 NOT NULL,
    total_bounces integer DEFAULT 0 NOT NULL,
    total_opens integer DEFAULT 0 NOT NULL,
    total_clicks integer DEFAULT 0 NOT NULL,
    total_unsubscribes integer DEFAULT 0 NOT NULL,
    total_conversions integer DEFAULT 0 NOT NULL,
    total_revenue numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    total_cost numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    open_rate numeric(5,2) DEFAULT '0'::numeric NOT NULL,
    click_rate numeric(5,2) DEFAULT '0'::numeric NOT NULL,
    conversion_rate numeric(5,2) DEFAULT '0'::numeric NOT NULL,
    roi numeric(10,2) DEFAULT '0'::numeric NOT NULL,
    calculated_at timestamp(0) without time zone NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT marketing_kpis_channel_check CHECK (((channel)::text = ANY ((ARRAY['email'::character varying, 'sms'::character varying, 'push'::character varying, 'social'::character varying, 'all'::character varying])::text[])))
);


--
-- Name: COLUMN marketing_kpis.open_rate; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.marketing_kpis.open_rate IS '%';


--
-- Name: COLUMN marketing_kpis.click_rate; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.marketing_kpis.click_rate IS '%';


--
-- Name: COLUMN marketing_kpis.conversion_rate; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.marketing_kpis.conversion_rate IS '%';


--
-- Name: COLUMN marketing_kpis.roi; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.marketing_kpis.roi IS 'Return on Investment';


--
-- Name: marketing_kpis_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.marketing_kpis_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: marketing_kpis_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.marketing_kpis_id_seq OWNED BY public.marketing_kpis.id;


--
-- Name: marketing_sources; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.marketing_sources (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    type character varying(255) DEFAULT 'organic'::character varying NOT NULL,
    utm_source character varying(100),
    utm_medium character varying(100),
    utm_campaign character varying(255),
    total_sessions integer DEFAULT 0 NOT NULL,
    total_users integer DEFAULT 0 NOT NULL,
    total_conversions integer DEFAULT 0 NOT NULL,
    total_revenue numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    cost_spent numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    conversion_rate numeric(5,2) DEFAULT '0'::numeric NOT NULL,
    roi numeric(10,2) DEFAULT '0'::numeric NOT NULL,
    cpa numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    last_updated_at timestamp(0) without time zone NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT marketing_sources_type_check CHECK (((type)::text = ANY ((ARRAY['paid'::character varying, 'organic'::character varying, 'referral'::character varying, 'direct'::character varying, 'social'::character varying, 'email'::character varying])::text[])))
);


--
-- Name: COLUMN marketing_sources.cpa; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.marketing_sources.cpa IS 'Cost Per Acquisition';


--
-- Name: marketing_sources_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.marketing_sources_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: marketing_sources_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.marketing_sources_id_seq OWNED BY public.marketing_sources.id;


--
-- Name: membership_tiers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.membership_tiers (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    code character varying(20) NOT NULL,
    min_points integer DEFAULT 0 NOT NULL,
    max_points integer,
    discount_percent numeric(8,2) NOT NULL,
    point_multiplier numeric(8,2) NOT NULL,
    sort_order integer DEFAULT 0 NOT NULL,
    color character varying(20),
    icon character varying(100),
    benefits text,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: COLUMN membership_tiers.min_points; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.membership_tiers.min_points IS 'Chi tiêu tối thiểu để đạt hạng';


--
-- Name: COLUMN membership_tiers.max_points; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.membership_tiers.max_points IS 'Chi tiêu tối đa của hạng';


--
-- Name: COLUMN membership_tiers.color; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.membership_tiers.color IS 'Màu badge';


--
-- Name: COLUMN membership_tiers.benefits; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.membership_tiers.benefits IS 'Quyền lợi (JSON)';


--
-- Name: membership_tiers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.membership_tiers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: membership_tiers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.membership_tiers_id_seq OWNED BY public.membership_tiers.id;


--
-- Name: message_attachments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.message_attachments (
    id bigint NOT NULL,
    message_id bigint NOT NULL,
    file_name character varying(255) NOT NULL,
    file_path character varying(255) NOT NULL,
    file_type character varying(50) NOT NULL,
    file_size bigint NOT NULL,
    thumbnail_path character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: message_attachments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.message_attachments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: message_attachments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.message_attachments_id_seq OWNED BY public.message_attachments.id;


--
-- Name: message_reads; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.message_reads (
    message_id bigint NOT NULL,
    user_id bigint NOT NULL,
    read_at timestamp(0) without time zone NOT NULL
);


--
-- Name: messages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.messages (
    id bigint NOT NULL,
    conversation_id bigint NOT NULL,
    user_id bigint,
    content text,
    type character varying(255) DEFAULT 'text'::character varying NOT NULL,
    metadata json,
    reply_to_id bigint,
    is_edited boolean DEFAULT false NOT NULL,
    deleted_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT messages_type_check CHECK (((type)::text = ANY ((ARRAY['text'::character varying, 'image'::character varying, 'file'::character varying, 'system'::character varying])::text[])))
);


--
-- Name: messages_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.messages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: messages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.messages_id_seq OWNED BY public.messages.id;


--
-- Name: migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


--
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- Name: notifications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.notifications (
    id uuid NOT NULL,
    user_id bigint NOT NULL,
    type character varying(255) NOT NULL,
    notifiable_type character varying(255),
    notifiable_id bigint,
    data json NOT NULL,
    read_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: order_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.order_items (
    id bigint NOT NULL,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    product_variant_id bigint,
    qty integer NOT NULL,
    price bigint NOT NULL,
    subtotal bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: order_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.order_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: order_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.order_items_id_seq OWNED BY public.order_items.id;


--
-- Name: orders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.orders (
    id bigint NOT NULL,
    user_id bigint,
    code character varying(255) NOT NULL,
    full_name character varying(255) NOT NULL,
    phone character varying(20) NOT NULL,
    email character varying(255),
    address_line character varying(255) NOT NULL,
    ward character varying(255),
    district character varying(255),
    province character varying(255),
    payment_method character varying(255) NOT NULL,
    status character varying(255) DEFAULT 'pending'::character varying NOT NULL,
    total_amount bigint NOT NULL,
    note text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    workflow_status character varying(255) DEFAULT 'pending_confirmation'::character varying NOT NULL,
    confirmed_at timestamp(0) without time zone,
    picked_at timestamp(0) without time zone,
    packed_at timestamp(0) without time zone,
    shipped_at timestamp(0) without time zone,
    confirmed_by bigint,
    cost_amount numeric(20,2) DEFAULT '0'::numeric NOT NULL,
    paid_amount numeric(20,2) DEFAULT '0'::numeric NOT NULL,
    remaining_amount numeric(20,2) DEFAULT '0'::numeric NOT NULL,
    delivered_at timestamp(0) without time zone,
    completed_at timestamp(0) without time zone,
    cancelled_at timestamp(0) without time zone,
    CONSTRAINT orders_workflow_status_check CHECK (((workflow_status)::text = ANY ((ARRAY['pending_confirmation'::character varying, 'picking'::character varying, 'packing'::character varying, 'shipped'::character varying, 'delivered'::character varying, 'cancelled'::character varying, 'returned'::character varying])::text[])))
);


--
-- Name: COLUMN orders.cost_amount; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.orders.cost_amount IS 'Giá vốn đơn hàng';


--
-- Name: COLUMN orders.paid_amount; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.orders.paid_amount IS 'Số tiền đã thanh toán';


--
-- Name: COLUMN orders.remaining_amount; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.orders.remaining_amount IS 'Số tiền còn lại';


--
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.orders_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.password_reset_tokens (
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


--
-- Name: payments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.payments (
    id bigint NOT NULL,
    order_id bigint NOT NULL,
    provider character varying(255) NOT NULL,
    amount bigint NOT NULL,
    status character varying(255) NOT NULL,
    transaction_id character varying(255),
    payload json,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: payments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.payments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: payments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.payments_id_seq OWNED BY public.payments.id;


--
-- Name: permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.permissions (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    code character varying(100) NOT NULL,
    module character varying(50) NOT NULL,
    action character varying(50) NOT NULL,
    description text,
    sort_order integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: COLUMN permissions.module; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.permissions.module IS 'products, orders, users, etc';


--
-- Name: COLUMN permissions.action; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.permissions.action IS 'view, create, edit, delete, export';


--
-- Name: permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.permissions_id_seq OWNED BY public.permissions.id;


--
-- Name: picking_list_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.picking_list_items (
    id bigint NOT NULL,
    picking_list_id bigint NOT NULL,
    product_id bigint NOT NULL,
    batch_id bigint,
    location character varying(100),
    required_quantity integer NOT NULL,
    picked_quantity integer,
    is_picked boolean DEFAULT false NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: COLUMN picking_list_items.location; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.picking_list_items.location IS 'Vị trí kệ';


--
-- Name: picking_list_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.picking_list_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: picking_list_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.picking_list_items_id_seq OWNED BY public.picking_list_items.id;


--
-- Name: picking_lists; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.picking_lists (
    id bigint NOT NULL,
    picking_code character varying(50) NOT NULL,
    order_id bigint NOT NULL,
    warehouse_id bigint,
    status character varying(255) DEFAULT 'pending'::character varying NOT NULL,
    started_at timestamp(0) without time zone,
    completed_at timestamp(0) without time zone,
    assigned_to bigint,
    created_by bigint,
    notes text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT picking_lists_status_check CHECK (((status)::text = ANY ((ARRAY['pending'::character varying, 'in_progress'::character varying, 'completed'::character varying, 'cancelled'::character varying])::text[])))
);


--
-- Name: picking_lists_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.picking_lists_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: picking_lists_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.picking_lists_id_seq OWNED BY public.picking_lists.id;


--
-- Name: point_transactions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.point_transactions (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    type character varying(255) NOT NULL,
    points integer NOT NULL,
    balance_after integer NOT NULL,
    reference_type character varying(50),
    reference_id bigint,
    description text,
    expires_at date,
    created_by bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT point_transactions_type_check CHECK (((type)::text = ANY ((ARRAY['earn'::character varying, 'redeem'::character varying, 'expire'::character varying, 'refund'::character varying, 'adjust'::character varying])::text[])))
);


--
-- Name: COLUMN point_transactions.reference_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.point_transactions.reference_type IS 'order, return, adjustment';


--
-- Name: point_transactions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.point_transactions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: point_transactions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.point_transactions_id_seq OWNED BY public.point_transactions.id;


--
-- Name: product_cost_history; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_cost_history (
    id bigint NOT NULL,
    product_id bigint NOT NULL,
    batch_id bigint,
    action character varying(255) NOT NULL,
    quantity integer NOT NULL,
    unit_cost numeric(15,2) NOT NULL,
    old_average_cost numeric(15,2) NOT NULL,
    new_average_cost numeric(15,2) NOT NULL,
    reference_type character varying(50),
    reference_id bigint,
    created_by bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT product_cost_history_action_check CHECK (((action)::text = ANY ((ARRAY['inbound'::character varying, 'outbound'::character varying, 'adjustment'::character varying])::text[])))
);


--
-- Name: COLUMN product_cost_history.reference_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.product_cost_history.reference_type IS 'inbound_receipt, order, adjustment';


--
-- Name: product_cost_history_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.product_cost_history_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: product_cost_history_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.product_cost_history_id_seq OWNED BY public.product_cost_history.id;


--
-- Name: product_costs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_costs (
    id bigint NOT NULL,
    product_id bigint NOT NULL,
    average_cost numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    last_cost numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    total_quantity integer DEFAULT 0 NOT NULL,
    total_value numeric(20,2) DEFAULT '0'::numeric NOT NULL,
    last_updated_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: COLUMN product_costs.average_cost; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.product_costs.average_cost IS 'Giá vốn bình quân';


--
-- Name: COLUMN product_costs.last_cost; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.product_costs.last_cost IS 'Giá vốn lần nhập cuối';


--
-- Name: COLUMN product_costs.total_quantity; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.product_costs.total_quantity IS 'Tổng số lượng tính giá vốn';


--
-- Name: COLUMN product_costs.total_value; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.product_costs.total_value IS 'Tổng giá trị';


--
-- Name: product_costs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.product_costs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: product_costs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.product_costs_id_seq OWNED BY public.product_costs.id;


--
-- Name: product_images; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_images (
    id bigint NOT NULL,
    product_id bigint NOT NULL,
    image_url character varying(255) NOT NULL,
    is_main boolean DEFAULT false NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: product_images_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.product_images_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: product_images_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.product_images_id_seq OWNED BY public.product_images.id;


--
-- Name: product_supplier; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_supplier (
    id bigint NOT NULL,
    product_id bigint NOT NULL,
    supplier_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: product_supplier_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.product_supplier_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: product_supplier_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.product_supplier_id_seq OWNED BY public.product_supplier.id;


--
-- Name: product_variants; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_variants (
    id bigint NOT NULL,
    product_id bigint NOT NULL,
    color character varying(255),
    stock integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    variant_type character varying(255) DEFAULT 'storage'::character varying NOT NULL,
    label character varying(255),
    color_code character varying(255),
    price_adjustment integer DEFAULT 0 NOT NULL,
    is_default boolean DEFAULT false NOT NULL
);


--
-- Name: product_variants_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.product_variants_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: product_variants_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.product_variants_id_seq OWNED BY public.product_variants.id;


--
-- Name: products; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.products (
    id bigint NOT NULL,
    category_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    slug character varying(255) NOT NULL,
    price bigint NOT NULL,
    short_description character varying(255),
    description text,
    thumbnail character varying(255),
    specs json,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    supplier_id bigint,
    warehouse_type text DEFAULT 'new'::text NOT NULL,
    sku character varying(255),
    min_stock_level integer DEFAULT 5 NOT NULL,
    storage_location character varying(255),
    manufacturer_name character varying(255),
    manufacturer_brand character varying(255),
    stock_quantity integer DEFAULT 0 NOT NULL,
    discount_percentage numeric(5,2) DEFAULT '0'::numeric NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    published_at timestamp(0) without time zone,
    faqs json,
    CONSTRAINT products_warehouse_type_check CHECK ((warehouse_type = ANY (ARRAY['new'::text, 'stock'::text, 'low_stock'::text, 'out_of_stock'::text])))
);


--
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.products_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- Name: promotion_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.promotion_items (
    id bigint NOT NULL,
    promotion_id bigint NOT NULL,
    product_id bigint,
    category_id bigint,
    min_qty integer DEFAULT 1 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: promotion_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.promotion_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: promotion_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.promotion_items_id_seq OWNED BY public.promotion_items.id;


--
-- Name: promotions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.promotions (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    code character varying(255),
    type character varying(255) NOT NULL,
    value integer NOT NULL,
    starts_at timestamp(0) without time zone,
    ends_at timestamp(0) without time zone,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: promotions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.promotions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: promotions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.promotions_id_seq OWNED BY public.promotions.id;


--
-- Name: purchase_requests; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.purchase_requests (
    id bigint NOT NULL,
    request_code character varying(50) NOT NULL,
    product_id bigint NOT NULL,
    warehouse_id bigint,
    supplier_id bigint,
    requested_quantity integer NOT NULL,
    current_stock integer NOT NULL,
    min_stock integer NOT NULL,
    status character varying(255) DEFAULT 'pending'::character varying NOT NULL,
    source character varying(255) DEFAULT 'manual'::character varying NOT NULL,
    notes text,
    requested_by bigint,
    approved_by bigint,
    approved_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    deleted_at timestamp(0) without time zone,
    CONSTRAINT purchase_requests_source_check CHECK (((source)::text = ANY ((ARRAY['auto'::character varying, 'manual'::character varying])::text[]))),
    CONSTRAINT purchase_requests_status_check CHECK (((status)::text = ANY ((ARRAY['pending'::character varying, 'approved'::character varying, 'rejected'::character varying, 'ordered'::character varying, 'completed'::character varying])::text[])))
);


--
-- Name: COLUMN purchase_requests.current_stock; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.purchase_requests.current_stock IS 'Tồn kho lúc tạo request';


--
-- Name: COLUMN purchase_requests.min_stock; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.purchase_requests.min_stock IS 'Ngưỡng min lúc tạo request';


--
-- Name: purchase_requests_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.purchase_requests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: purchase_requests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.purchase_requests_id_seq OWNED BY public.purchase_requests.id;


--
-- Name: quality_checks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.quality_checks (
    id bigint NOT NULL,
    product_id bigint NOT NULL,
    supplier_id bigint NOT NULL,
    inspector_id bigint NOT NULL,
    check_date date NOT NULL,
    score integer DEFAULT 0 NOT NULL,
    notes text,
    issues json,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    inbound_batch_id bigint,
    warehouse_id bigint,
    quantity_passed integer DEFAULT 0 NOT NULL,
    quantity_failed integer DEFAULT 0 NOT NULL,
    is_rollback boolean DEFAULT false NOT NULL,
    approved_by bigint,
    approved_at timestamp(0) without time zone,
    status character varying(255) DEFAULT 'pass'::character varying NOT NULL,
    CONSTRAINT quality_checks_status_check CHECK (((status)::text = ANY ((ARRAY['pass'::character varying, 'fail'::character varying, 'partial'::character varying])::text[])))
);


--
-- Name: quality_checks_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.quality_checks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: quality_checks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.quality_checks_id_seq OWNED BY public.quality_checks.id;


--
-- Name: quotation_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.quotation_items (
    id bigint NOT NULL,
    quotation_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price bigint NOT NULL,
    discount bigint DEFAULT '0'::bigint NOT NULL,
    tax bigint DEFAULT '0'::bigint NOT NULL,
    subtotal integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: quotation_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.quotation_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: quotation_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.quotation_items_id_seq OWNED BY public.quotation_items.id;


--
-- Name: quotations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.quotations (
    id bigint NOT NULL,
    code character varying(255) NOT NULL,
    name character varying(255),
    customer_id bigint NOT NULL,
    user_id bigint NOT NULL,
    status character varying(255) DEFAULT 'pending'::character varying NOT NULL,
    valid_until date NOT NULL,
    total_amount bigint DEFAULT '0'::bigint NOT NULL,
    note text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: quotations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.quotations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: quotations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.quotations_id_seq OWNED BY public.quotations.id;


--
-- Name: return_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.return_items (
    id bigint NOT NULL,
    return_id bigint NOT NULL,
    product_id bigint NOT NULL,
    order_item_id bigint,
    quantity integer NOT NULL,
    unit_price numeric(15,2) NOT NULL,
    condition character varying(255) DEFAULT 'good'::character varying NOT NULL,
    can_restock boolean DEFAULT true NOT NULL,
    inspection_notes text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT return_items_condition_check CHECK (((condition)::text = ANY ((ARRAY['good'::character varying, 'damaged'::character varying, 'defective'::character varying, 'opened'::character varying])::text[])))
);


--
-- Name: COLUMN return_items.can_restock; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.return_items.can_restock IS 'Có thể nhập lại kho';


--
-- Name: return_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.return_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: return_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.return_items_id_seq OWNED BY public.return_items.id;


--
-- Name: returns; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.returns (
    id bigint NOT NULL,
    return_code character varying(50) NOT NULL,
    order_id bigint NOT NULL,
    customer_id bigint,
    status character varying(255) DEFAULT 'requested'::character varying NOT NULL,
    return_type character varying(255) DEFAULT 'refund'::character varying NOT NULL,
    reason text,
    total_amount numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    refund_amount numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    points_returned integer DEFAULT 0 NOT NULL,
    received_at timestamp(0) without time zone,
    inspected_at timestamp(0) without time zone,
    completed_at timestamp(0) without time zone,
    processed_by bigint,
    created_by bigint,
    notes text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    deleted_at timestamp(0) without time zone,
    CONSTRAINT returns_return_type_check CHECK (((return_type)::text = ANY ((ARRAY['refund'::character varying, 'exchange'::character varying, 'store_credit'::character varying])::text[]))),
    CONSTRAINT returns_status_check CHECK (((status)::text = ANY ((ARRAY['requested'::character varying, 'approved'::character varying, 'receiving'::character varying, 'inspecting'::character varying, 'completed'::character varying, 'rejected'::character varying, 'cancelled'::character varying])::text[])))
);


--
-- Name: COLUMN returns.points_returned; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.returns.points_returned IS 'Điểm hoàn lại';


--
-- Name: returns_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.returns_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: returns_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.returns_id_seq OWNED BY public.returns.id;


--
-- Name: reviews; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.reviews (
    id bigint NOT NULL,
    product_id bigint NOT NULL,
    user_id bigint NOT NULL,
    rating smallint NOT NULL,
    content text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    parent_id bigint,
    is_admin_reply boolean DEFAULT false NOT NULL
);


--
-- Name: reviews_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.reviews_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: reviews_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.reviews_id_seq OWNED BY public.reviews.id;


--
-- Name: rights; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rights (
    id bigint NOT NULL,
    name character varying(70) NOT NULL,
    description character varying(255),
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: rights_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.rights_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: rights_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.rights_id_seq OWNED BY public.rights.id;


--
-- Name: role_permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.role_permissions (
    id bigint NOT NULL,
    role_id bigint NOT NULL,
    permission_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: role_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.role_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: role_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.role_permissions_id_seq OWNED BY public.role_permissions.id;


--
-- Name: role_right; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.role_right (
    id bigint NOT NULL,
    role_id bigint NOT NULL,
    right_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: role_right_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.role_right_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: role_right_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.role_right_id_seq OWNED BY public.role_right.id;


--
-- Name: roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles (
    id bigint NOT NULL,
    name character varying(70) NOT NULL,
    description character varying(255),
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.roles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- Name: segment_customers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.segment_customers (
    id bigint NOT NULL,
    segment_id bigint NOT NULL,
    user_id bigint NOT NULL,
    source character varying(255) DEFAULT 'auto'::character varying NOT NULL,
    added_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT segment_customers_source_check CHECK (((source)::text = ANY ((ARRAY['manual'::character varying, 'auto'::character varying])::text[])))
);


--
-- Name: segment_customers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.segment_customers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: segment_customers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.segment_customers_id_seq OWNED BY public.segment_customers.id;


--
-- Name: segment_histories; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.segment_histories (
    id bigint NOT NULL,
    segment_id bigint NOT NULL,
    customer_count integer NOT NULL,
    customers_added integer DEFAULT 0 NOT NULL,
    customers_removed integer DEFAULT 0 NOT NULL,
    calculated_at timestamp(0) without time zone NOT NULL
);


--
-- Name: segment_histories_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.segment_histories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: segment_histories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.segment_histories_id_seq OWNED BY public.segment_histories.id;


--
-- Name: sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


--
-- Name: settings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.settings (
    id bigint NOT NULL,
    "group" character varying(255) NOT NULL,
    key character varying(255) NOT NULL,
    value text,
    type character varying(255) DEFAULT 'string'::character varying NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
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
-- Name: shipments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.shipments (
    id bigint NOT NULL,
    order_id bigint NOT NULL,
    carrier character varying(255),
    tracking_code character varying(255),
    status character varying(255) DEFAULT 'pending'::character varying NOT NULL,
    shipping_fee bigint DEFAULT '0'::bigint NOT NULL,
    estimated_delivery_date timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    shipper_id bigint,
    current_lat numeric(10,8),
    current_lng numeric(11,8),
    tracking_number character varying(255),
    delivered_at timestamp(0) without time zone
);


--
-- Name: shipments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.shipments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: shipments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.shipments_id_seq OWNED BY public.shipments.id;


--
-- Name: shipping_partners; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.shipping_partners (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    code character varying(255) NOT NULL,
    logo character varying(255),
    api_key character varying(255),
    api_secret character varying(255),
    api_url character varying(255),
    is_active boolean DEFAULT false NOT NULL,
    config json,
    supported_services json,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: shipping_partners_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.shipping_partners_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: shipping_partners_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.shipping_partners_id_seq OWNED BY public.shipping_partners.id;


--
-- Name: stock_movements_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.stock_movements_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: stock_movements_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.stock_movements_id_seq OWNED BY public.inventory_logs.id;


--
-- Name: stocks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.stocks (
    id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    product_id bigint NOT NULL,
    product_variant_id bigint,
    quantity integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    expiry_date date,
    inbound_batch_id bigint,
    quality_check_id bigint,
    available_quantity integer DEFAULT 0 NOT NULL
);


--
-- Name: stocks_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.stocks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: stocks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.stocks_id_seq OWNED BY public.stocks.id;


--
-- Name: stocktake_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.stocktake_items (
    id bigint NOT NULL,
    stocktake_id bigint NOT NULL,
    product_id bigint NOT NULL,
    batch_id bigint,
    system_quantity integer NOT NULL,
    actual_quantity integer,
    difference integer,
    reason text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: COLUMN stocktake_items.system_quantity; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stocktake_items.system_quantity IS 'Tồn hệ thống';


--
-- Name: COLUMN stocktake_items.actual_quantity; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stocktake_items.actual_quantity IS 'Tồn thực tế';


--
-- Name: COLUMN stocktake_items.difference; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stocktake_items.difference IS 'Chênh lệch';


--
-- Name: COLUMN stocktake_items.reason; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stocktake_items.reason IS 'Giải trình chênh lệch';


--
-- Name: stocktake_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.stocktake_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: stocktake_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.stocktake_items_id_seq OWNED BY public.stocktake_items.id;


--
-- Name: stocktakes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.stocktakes (
    id bigint NOT NULL,
    stocktake_code character varying(50) NOT NULL,
    warehouse_id bigint,
    status character varying(255) DEFAULT 'draft'::character varying NOT NULL,
    started_at timestamp(0) without time zone,
    completed_at timestamp(0) without time zone,
    is_locked boolean DEFAULT false NOT NULL,
    notes text,
    created_by bigint,
    approved_by bigint,
    approved_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    deleted_at timestamp(0) without time zone,
    CONSTRAINT stocktakes_status_check CHECK (((status)::text = ANY ((ARRAY['draft'::character varying, 'in_progress'::character varying, 'pending_approval'::character varying, 'approved'::character varying, 'cancelled'::character varying])::text[])))
);


--
-- Name: COLUMN stocktakes.is_locked; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stocktakes.is_locked IS 'Khóa kho khi kiểm kê';


--
-- Name: stocktakes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.stocktakes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: stocktakes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.stocktakes_id_seq OWNED BY public.stocktakes.id;


--
-- Name: suppliers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.suppliers (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    contact_person character varying(255),
    email character varying(255),
    phone character varying(255),
    address text,
    status character varying(255) DEFAULT 'active'::character varying NOT NULL,
    rating numeric(3,2) DEFAULT '0'::numeric NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT suppliers_status_check CHECK (((status)::text = ANY ((ARRAY['active'::character varying, 'inactive'::character varying])::text[])))
);


--
-- Name: suppliers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.suppliers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: suppliers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.suppliers_id_seq OWNED BY public.suppliers.id;


--
-- Name: tasks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tasks (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    assignee_id bigint,
    created_by bigint,
    status character varying(255) DEFAULT 'todo'::character varying NOT NULL,
    priority character varying(255) DEFAULT 'medium'::character varying NOT NULL,
    due_date date,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT tasks_priority_check CHECK (((priority)::text = ANY ((ARRAY['low'::character varying, 'medium'::character varying, 'high'::character varying, 'urgent'::character varying])::text[]))),
    CONSTRAINT tasks_status_check CHECK (((status)::text = ANY ((ARRAY['todo'::character varying, 'in_progress'::character varying, 'review'::character varying, 'done'::character varying])::text[])))
);


--
-- Name: tasks_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.tasks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tasks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.tasks_id_seq OWNED BY public.tasks.id;


--
-- Name: translations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.translations (
    id bigint NOT NULL,
    "group" character varying(255) NOT NULL,
    key character varying(255) NOT NULL,
    locale character varying(10) NOT NULL,
    value text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    deleted_at timestamp(0) without time zone
);


--
-- Name: translations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.translations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: translations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.translations_id_seq OWNED BY public.translations.id;


--
-- Name: user_accesses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_accesses (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    access_date timestamp(0) without time zone NOT NULL,
    is_successful_login boolean DEFAULT true NOT NULL,
    ip_address character varying(45),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: user_accesses_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.user_accesses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_accesses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.user_accesses_id_seq OWNED BY public.user_accesses.id;


--
-- Name: user_right; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_right (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    right_id bigint NOT NULL,
    suppress boolean DEFAULT false NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: user_right_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.user_right_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_right_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.user_right_id_seq OWNED BY public.user_right.id;


--
-- Name: user_role; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_role (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    role_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: user_role_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.user_role_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_role_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.user_role_id_seq OWNED BY public.user_role.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    email_verified_at timestamp(0) without time zone,
    password character varying(255) NOT NULL,
    remember_token character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    language character varying(2) DEFAULT 'vi'::character varying NOT NULL,
    created_by bigint,
    updated_by bigint,
    deleted_by bigint,
    deleted_at timestamp(0) without time zone,
    active boolean DEFAULT true NOT NULL,
    avatar character varying(255),
    last_seen_at timestamp(0) without time zone
);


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
-- Name: warehouses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.warehouses (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    code character varying(255) NOT NULL,
    address character varying(255),
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: warehouses_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.warehouses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: warehouses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.warehouses_id_seq OWNED BY public.warehouses.id;


--
-- Name: warranties; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.warranties (
    id bigint NOT NULL,
    warranty_code character varying(255) NOT NULL,
    product_id bigint NOT NULL,
    order_id bigint,
    customer_id bigint,
    start_date date NOT NULL,
    end_date date NOT NULL,
    status character varying(255) DEFAULT 'active'::character varying NOT NULL,
    notes text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT warranties_status_check CHECK (((status)::text = ANY ((ARRAY['active'::character varying, 'claimed'::character varying, 'expired'::character varying, 'void'::character varying])::text[])))
);


--
-- Name: warranties_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.warranties_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: warranties_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.warranties_id_seq OWNED BY public.warranties.id;


--
-- Name: warranty_claims; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.warranty_claims (
    id bigint NOT NULL,
    warranty_id bigint NOT NULL,
    issue_description text NOT NULL,
    status character varying(255) DEFAULT 'pending'::character varying NOT NULL,
    resolution text,
    handled_by bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT warranty_claims_status_check CHECK (((status)::text = ANY ((ARRAY['pending'::character varying, 'approved'::character varying, 'rejected'::character varying, 'completed'::character varying])::text[])))
);


--
-- Name: warranty_claims_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.warranty_claims_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: warranty_claims_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.warranty_claims_id_seq OWNED BY public.warranty_claims.id;


--
-- Name: wishlist_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.wishlist_items (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    product_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: wishlist_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.wishlist_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: wishlist_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.wishlist_items_id_seq OWNED BY public.wishlist_items.id;


--
-- Name: account_payables id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.account_payables ALTER COLUMN id SET DEFAULT nextval('public.account_payables_id_seq'::regclass);


--
-- Name: account_receivables id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.account_receivables ALTER COLUMN id SET DEFAULT nextval('public.account_receivables_id_seq'::regclass);


--
-- Name: api_logs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.api_logs ALTER COLUMN id SET DEFAULT nextval('public.api_logs_id_seq'::regclass);


--
-- Name: appointments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.appointments ALTER COLUMN id SET DEFAULT nextval('public.appointments_id_seq'::regclass);


--
-- Name: articles id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.articles ALTER COLUMN id SET DEFAULT nextval('public.articles_id_seq'::regclass);


--
-- Name: attendances id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendances ALTER COLUMN id SET DEFAULT nextval('public.attendances_id_seq'::regclass);


--
-- Name: attribution_touchpoints id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attribution_touchpoints ALTER COLUMN id SET DEFAULT nextval('public.attribution_touchpoints_id_seq'::regclass);


--
-- Name: audit_logs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_logs ALTER COLUMN id SET DEFAULT nextval('public.audit_logs_id_seq'::regclass);


--
-- Name: batches id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.batches ALTER COLUMN id SET DEFAULT nextval('public.batches_id_seq'::regclass);


--
-- Name: cart_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cart_items ALTER COLUMN id SET DEFAULT nextval('public.cart_items_id_seq'::regclass);


--
-- Name: carts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.carts ALTER COLUMN id SET DEFAULT nextval('public.carts_id_seq'::regclass);


--
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- Name: cod_reconciliation_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cod_reconciliation_items ALTER COLUMN id SET DEFAULT nextval('public.cod_reconciliation_items_id_seq'::regclass);


--
-- Name: cod_reconciliations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cod_reconciliations ALTER COLUMN id SET DEFAULT nextval('public.cod_reconciliations_id_seq'::regclass);


--
-- Name: content_translations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_translations ALTER COLUMN id SET DEFAULT nextval('public.content_translations_id_seq'::regclass);


--
-- Name: conversations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversations ALTER COLUMN id SET DEFAULT nextval('public.conversations_id_seq'::regclass);


--
-- Name: coupon_generation_batches id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coupon_generation_batches ALTER COLUMN id SET DEFAULT nextval('public.coupon_generation_batches_id_seq'::regclass);


--
-- Name: coupon_usages id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coupon_usages ALTER COLUMN id SET DEFAULT nextval('public.coupon_usages_id_seq'::regclass);


--
-- Name: coupons id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coupons ALTER COLUMN id SET DEFAULT nextval('public.coupons_id_seq'::regclass);


--
-- Name: customer_memberships id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_memberships ALTER COLUMN id SET DEFAULT nextval('public.customer_memberships_id_seq'::regclass);


--
-- Name: customer_points id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_points ALTER COLUMN id SET DEFAULT nextval('public.customer_points_id_seq'::regclass);


--
-- Name: customer_segments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_segments ALTER COLUMN id SET DEFAULT nextval('public.customer_segments_id_seq'::regclass);


--
-- Name: customer_value_tracking id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_value_tracking ALTER COLUMN id SET DEFAULT nextval('public.customer_value_tracking_id_seq'::regclass);


--
-- Name: debt_payments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.debt_payments ALTER COLUMN id SET DEFAULT nextval('public.debt_payments_id_seq'::regclass);


--
-- Name: email_campaigns id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.email_campaigns ALTER COLUMN id SET DEFAULT nextval('public.email_campaigns_id_seq'::regclass);


--
-- Name: email_templates id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.email_templates ALTER COLUMN id SET DEFAULT nextval('public.email_templates_id_seq'::regclass);


--
-- Name: employee_kpis id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_kpis ALTER COLUMN id SET DEFAULT nextval('public.employee_kpis_id_seq'::regclass);


--
-- Name: employees id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees ALTER COLUMN id SET DEFAULT nextval('public.employees_id_seq'::regclass);


--
-- Name: expense_categories id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.expense_categories ALTER COLUMN id SET DEFAULT nextval('public.expense_categories_id_seq'::regclass);


--
-- Name: expenses id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.expenses ALTER COLUMN id SET DEFAULT nextval('public.expenses_id_seq'::regclass);


--
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- Name: finance_transactions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.finance_transactions ALTER COLUMN id SET DEFAULT nextval('public.finance_transactions_id_seq'::regclass);


--
-- Name: friendships id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.friendships ALTER COLUMN id SET DEFAULT nextval('public.friendships_id_seq'::regclass);


--
-- Name: funds id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.funds ALTER COLUMN id SET DEFAULT nextval('public.funds_id_seq'::regclass);


--
-- Name: guest_chat_sessions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.guest_chat_sessions ALTER COLUMN id SET DEFAULT nextval('public.guest_chat_sessions_id_seq'::regclass);


--
-- Name: inbound_batch_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inbound_batch_items ALTER COLUMN id SET DEFAULT nextval('public.inbound_batch_items_id_seq'::regclass);


--
-- Name: inbound_batches id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inbound_batches ALTER COLUMN id SET DEFAULT nextval('public.inbound_batches_id_seq'::regclass);


--
-- Name: internal_transfer_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.internal_transfer_items ALTER COLUMN id SET DEFAULT nextval('public.internal_transfer_items_id_seq'::regclass);


--
-- Name: internal_transfers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.internal_transfers ALTER COLUMN id SET DEFAULT nextval('public.internal_transfers_id_seq'::regclass);


--
-- Name: inventory_logs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_logs ALTER COLUMN id SET DEFAULT nextval('public.stock_movements_id_seq'::regclass);


--
-- Name: inventory_settings id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_settings ALTER COLUMN id SET DEFAULT nextval('public.inventory_settings_id_seq'::regclass);


--
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- Name: languages id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.languages ALTER COLUMN id SET DEFAULT nextval('public.languages_id_seq'::regclass);


--
-- Name: lead_activities id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lead_activities ALTER COLUMN id SET DEFAULT nextval('public.lead_activities_id_seq'::regclass);


--
-- Name: lead_score_histories id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lead_score_histories ALTER COLUMN id SET DEFAULT nextval('public.lead_score_histories_id_seq'::regclass);


--
-- Name: leads id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leads ALTER COLUMN id SET DEFAULT nextval('public.leads_id_seq'::regclass);


--
-- Name: loyalty_accounts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.loyalty_accounts ALTER COLUMN id SET DEFAULT nextval('public.loyalty_accounts_id_seq'::regclass);


--
-- Name: loyalty_transactions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.loyalty_transactions ALTER COLUMN id SET DEFAULT nextval('public.loyalty_transactions_id_seq'::regclass);


--
-- Name: marketing_automations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.marketing_automations ALTER COLUMN id SET DEFAULT nextval('public.marketing_automations_id_seq'::regclass);


--
-- Name: marketing_kpis id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.marketing_kpis ALTER COLUMN id SET DEFAULT nextval('public.marketing_kpis_id_seq'::regclass);


--
-- Name: marketing_sources id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.marketing_sources ALTER COLUMN id SET DEFAULT nextval('public.marketing_sources_id_seq'::regclass);


--
-- Name: membership_tiers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.membership_tiers ALTER COLUMN id SET DEFAULT nextval('public.membership_tiers_id_seq'::regclass);


--
-- Name: message_attachments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.message_attachments ALTER COLUMN id SET DEFAULT nextval('public.message_attachments_id_seq'::regclass);


--
-- Name: messages id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages ALTER COLUMN id SET DEFAULT nextval('public.messages_id_seq'::regclass);


--
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- Name: order_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items ALTER COLUMN id SET DEFAULT nextval('public.order_items_id_seq'::regclass);


--
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- Name: payments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payments ALTER COLUMN id SET DEFAULT nextval('public.payments_id_seq'::regclass);


--
-- Name: permissions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions ALTER COLUMN id SET DEFAULT nextval('public.permissions_id_seq'::regclass);


--
-- Name: picking_list_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.picking_list_items ALTER COLUMN id SET DEFAULT nextval('public.picking_list_items_id_seq'::regclass);


--
-- Name: picking_lists id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.picking_lists ALTER COLUMN id SET DEFAULT nextval('public.picking_lists_id_seq'::regclass);


--
-- Name: point_transactions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.point_transactions ALTER COLUMN id SET DEFAULT nextval('public.point_transactions_id_seq'::regclass);


--
-- Name: product_cost_history id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_cost_history ALTER COLUMN id SET DEFAULT nextval('public.product_cost_history_id_seq'::regclass);


--
-- Name: product_costs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_costs ALTER COLUMN id SET DEFAULT nextval('public.product_costs_id_seq'::regclass);


--
-- Name: product_images id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_images ALTER COLUMN id SET DEFAULT nextval('public.product_images_id_seq'::regclass);


--
-- Name: product_supplier id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_supplier ALTER COLUMN id SET DEFAULT nextval('public.product_supplier_id_seq'::regclass);


--
-- Name: product_variants id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_variants ALTER COLUMN id SET DEFAULT nextval('public.product_variants_id_seq'::regclass);


--
-- Name: products id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- Name: promotion_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.promotion_items ALTER COLUMN id SET DEFAULT nextval('public.promotion_items_id_seq'::regclass);


--
-- Name: promotions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.promotions ALTER COLUMN id SET DEFAULT nextval('public.promotions_id_seq'::regclass);


--
-- Name: purchase_requests id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchase_requests ALTER COLUMN id SET DEFAULT nextval('public.purchase_requests_id_seq'::regclass);


--
-- Name: quality_checks id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quality_checks ALTER COLUMN id SET DEFAULT nextval('public.quality_checks_id_seq'::regclass);


--
-- Name: quotation_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quotation_items ALTER COLUMN id SET DEFAULT nextval('public.quotation_items_id_seq'::regclass);


--
-- Name: quotations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quotations ALTER COLUMN id SET DEFAULT nextval('public.quotations_id_seq'::regclass);


--
-- Name: return_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.return_items ALTER COLUMN id SET DEFAULT nextval('public.return_items_id_seq'::regclass);


--
-- Name: returns id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.returns ALTER COLUMN id SET DEFAULT nextval('public.returns_id_seq'::regclass);


--
-- Name: reviews id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reviews ALTER COLUMN id SET DEFAULT nextval('public.reviews_id_seq'::regclass);


--
-- Name: rights id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rights ALTER COLUMN id SET DEFAULT nextval('public.rights_id_seq'::regclass);


--
-- Name: role_permissions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_permissions ALTER COLUMN id SET DEFAULT nextval('public.role_permissions_id_seq'::regclass);


--
-- Name: role_right id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_right ALTER COLUMN id SET DEFAULT nextval('public.role_right_id_seq'::regclass);


--
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- Name: segment_customers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment_customers ALTER COLUMN id SET DEFAULT nextval('public.segment_customers_id_seq'::regclass);


--
-- Name: segment_histories id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment_histories ALTER COLUMN id SET DEFAULT nextval('public.segment_histories_id_seq'::regclass);


--
-- Name: settings id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.settings ALTER COLUMN id SET DEFAULT nextval('public.settings_id_seq'::regclass);


--
-- Name: shipments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments ALTER COLUMN id SET DEFAULT nextval('public.shipments_id_seq'::regclass);


--
-- Name: shipping_partners id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipping_partners ALTER COLUMN id SET DEFAULT nextval('public.shipping_partners_id_seq'::regclass);


--
-- Name: stocks id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocks ALTER COLUMN id SET DEFAULT nextval('public.stocks_id_seq'::regclass);


--
-- Name: stocktake_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocktake_items ALTER COLUMN id SET DEFAULT nextval('public.stocktake_items_id_seq'::regclass);


--
-- Name: stocktakes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocktakes ALTER COLUMN id SET DEFAULT nextval('public.stocktakes_id_seq'::regclass);


--
-- Name: suppliers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.suppliers ALTER COLUMN id SET DEFAULT nextval('public.suppliers_id_seq'::regclass);


--
-- Name: tasks id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tasks ALTER COLUMN id SET DEFAULT nextval('public.tasks_id_seq'::regclass);


--
-- Name: translations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.translations ALTER COLUMN id SET DEFAULT nextval('public.translations_id_seq'::regclass);


--
-- Name: user_accesses id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_accesses ALTER COLUMN id SET DEFAULT nextval('public.user_accesses_id_seq'::regclass);


--
-- Name: user_right id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_right ALTER COLUMN id SET DEFAULT nextval('public.user_right_id_seq'::regclass);


--
-- Name: user_role id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_role ALTER COLUMN id SET DEFAULT nextval('public.user_role_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: warehouses id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.warehouses ALTER COLUMN id SET DEFAULT nextval('public.warehouses_id_seq'::regclass);


--
-- Name: warranties id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.warranties ALTER COLUMN id SET DEFAULT nextval('public.warranties_id_seq'::regclass);


--
-- Name: warranty_claims id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.warranty_claims ALTER COLUMN id SET DEFAULT nextval('public.warranty_claims_id_seq'::regclass);


--
-- Name: wishlist_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wishlist_items ALTER COLUMN id SET DEFAULT nextval('public.wishlist_items_id_seq'::regclass);


--
-- Name: account_payables account_payables_ap_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.account_payables
    ADD CONSTRAINT account_payables_ap_code_unique UNIQUE (ap_code);


--
-- Name: account_payables account_payables_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.account_payables
    ADD CONSTRAINT account_payables_pkey PRIMARY KEY (id);


--
-- Name: account_receivables account_receivables_ar_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.account_receivables
    ADD CONSTRAINT account_receivables_ar_code_unique UNIQUE (ar_code);


--
-- Name: account_receivables account_receivables_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.account_receivables
    ADD CONSTRAINT account_receivables_pkey PRIMARY KEY (id);


--
-- Name: api_logs api_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.api_logs
    ADD CONSTRAINT api_logs_pkey PRIMARY KEY (id);


--
-- Name: appointments appointments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.appointments
    ADD CONSTRAINT appointments_pkey PRIMARY KEY (id);


--
-- Name: articles articles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.articles
    ADD CONSTRAINT articles_pkey PRIMARY KEY (id);


--
-- Name: articles articles_slug_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.articles
    ADD CONSTRAINT articles_slug_unique UNIQUE (slug);


--
-- Name: attendances attendances_employee_id_date_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendances
    ADD CONSTRAINT attendances_employee_id_date_unique UNIQUE (employee_id, date);


--
-- Name: attendances attendances_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendances
    ADD CONSTRAINT attendances_pkey PRIMARY KEY (id);


--
-- Name: attribution_touchpoints attribution_touchpoints_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attribution_touchpoints
    ADD CONSTRAINT attribution_touchpoints_pkey PRIMARY KEY (id);


--
-- Name: audit_logs audit_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_logs
    ADD CONSTRAINT audit_logs_pkey PRIMARY KEY (id);


--
-- Name: batches batches_batch_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.batches
    ADD CONSTRAINT batches_batch_code_unique UNIQUE (batch_code);


--
-- Name: batches batches_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.batches
    ADD CONSTRAINT batches_pkey PRIMARY KEY (id);


--
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- Name: cart_items cart_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cart_items
    ADD CONSTRAINT cart_items_pkey PRIMARY KEY (id);


--
-- Name: carts carts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.carts
    ADD CONSTRAINT carts_pkey PRIMARY KEY (id);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- Name: categories categories_slug_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_slug_unique UNIQUE (slug);


--
-- Name: cod_reconciliation_items cod_reconciliation_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cod_reconciliation_items
    ADD CONSTRAINT cod_reconciliation_items_pkey PRIMARY KEY (id);


--
-- Name: cod_reconciliation_items cod_reconciliation_items_reconciliation_id_order_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cod_reconciliation_items
    ADD CONSTRAINT cod_reconciliation_items_reconciliation_id_order_id_unique UNIQUE (reconciliation_id, order_id);


--
-- Name: cod_reconciliations cod_reconciliations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cod_reconciliations
    ADD CONSTRAINT cod_reconciliations_pkey PRIMARY KEY (id);


--
-- Name: cod_reconciliations cod_reconciliations_reconciliation_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cod_reconciliations
    ADD CONSTRAINT cod_reconciliations_reconciliation_code_unique UNIQUE (reconciliation_code);


--
-- Name: content_translations content_trans_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_translations
    ADD CONSTRAINT content_trans_unique UNIQUE (translatable_type, translatable_id, field, locale);


--
-- Name: content_translations content_translations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_translations
    ADD CONSTRAINT content_translations_pkey PRIMARY KEY (id);


--
-- Name: conversation_user conversation_user_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversation_user
    ADD CONSTRAINT conversation_user_pkey PRIMARY KEY (conversation_id, user_id);


--
-- Name: conversations conversations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversations
    ADD CONSTRAINT conversations_pkey PRIMARY KEY (id);


--
-- Name: coupon_generation_batches coupon_generation_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coupon_generation_batches
    ADD CONSTRAINT coupon_generation_batches_pkey PRIMARY KEY (id);


--
-- Name: coupon_usages coupon_usages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coupon_usages
    ADD CONSTRAINT coupon_usages_pkey PRIMARY KEY (id);


--
-- Name: coupons coupons_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coupons
    ADD CONSTRAINT coupons_code_unique UNIQUE (code);


--
-- Name: coupons coupons_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coupons
    ADD CONSTRAINT coupons_pkey PRIMARY KEY (id);


--
-- Name: customer_memberships customer_memberships_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_memberships
    ADD CONSTRAINT customer_memberships_pkey PRIMARY KEY (id);


--
-- Name: customer_memberships customer_memberships_user_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_memberships
    ADD CONSTRAINT customer_memberships_user_id_unique UNIQUE (user_id);


--
-- Name: customer_points customer_points_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_points
    ADD CONSTRAINT customer_points_pkey PRIMARY KEY (id);


--
-- Name: customer_points customer_points_user_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_points
    ADD CONSTRAINT customer_points_user_id_unique UNIQUE (user_id);


--
-- Name: customer_segments customer_segments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_segments
    ADD CONSTRAINT customer_segments_pkey PRIMARY KEY (id);


--
-- Name: customer_value_tracking customer_value_tracking_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_value_tracking
    ADD CONSTRAINT customer_value_tracking_pkey PRIMARY KEY (id);


--
-- Name: customer_value_tracking customer_value_tracking_user_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_value_tracking
    ADD CONSTRAINT customer_value_tracking_user_id_unique UNIQUE (user_id);


--
-- Name: debt_payments debt_payments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.debt_payments
    ADD CONSTRAINT debt_payments_pkey PRIMARY KEY (id);


--
-- Name: email_campaigns email_campaigns_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.email_campaigns
    ADD CONSTRAINT email_campaigns_pkey PRIMARY KEY (id);


--
-- Name: email_templates email_templates_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.email_templates
    ADD CONSTRAINT email_templates_code_unique UNIQUE (code);


--
-- Name: email_templates email_templates_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.email_templates
    ADD CONSTRAINT email_templates_pkey PRIMARY KEY (id);


--
-- Name: employee_kpis employee_kpi_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_kpis
    ADD CONSTRAINT employee_kpi_unique UNIQUE (user_id, period_start, period_end, period_type);


--
-- Name: employee_kpis employee_kpis_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_kpis
    ADD CONSTRAINT employee_kpis_pkey PRIMARY KEY (id);


--
-- Name: employees employees_employee_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_employee_code_unique UNIQUE (employee_code);


--
-- Name: employees employees_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_pkey PRIMARY KEY (id);


--
-- Name: expense_categories expense_categories_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.expense_categories
    ADD CONSTRAINT expense_categories_code_unique UNIQUE (code);


--
-- Name: expense_categories expense_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.expense_categories
    ADD CONSTRAINT expense_categories_pkey PRIMARY KEY (id);


--
-- Name: expenses expenses_expense_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.expenses
    ADD CONSTRAINT expenses_expense_code_unique UNIQUE (expense_code);


--
-- Name: expenses expenses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.expenses
    ADD CONSTRAINT expenses_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- Name: finance_transactions finance_transactions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.finance_transactions
    ADD CONSTRAINT finance_transactions_pkey PRIMARY KEY (id);


--
-- Name: finance_transactions finance_transactions_transaction_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.finance_transactions
    ADD CONSTRAINT finance_transactions_transaction_code_unique UNIQUE (transaction_code);


--
-- Name: friendships friendships_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.friendships
    ADD CONSTRAINT friendships_pkey PRIMARY KEY (id);


--
-- Name: friendships friendships_user_id_friend_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.friendships
    ADD CONSTRAINT friendships_user_id_friend_id_unique UNIQUE (user_id, friend_id);


--
-- Name: funds funds_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.funds
    ADD CONSTRAINT funds_code_unique UNIQUE (code);


--
-- Name: funds funds_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.funds
    ADD CONSTRAINT funds_pkey PRIMARY KEY (id);


--
-- Name: guest_chat_sessions guest_chat_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.guest_chat_sessions
    ADD CONSTRAINT guest_chat_sessions_pkey PRIMARY KEY (id);


--
-- Name: guest_chat_sessions guest_chat_sessions_session_token_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.guest_chat_sessions
    ADD CONSTRAINT guest_chat_sessions_session_token_unique UNIQUE (session_token);


--
-- Name: inbound_batch_items inbound_batch_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inbound_batch_items
    ADD CONSTRAINT inbound_batch_items_pkey PRIMARY KEY (id);


--
-- Name: inbound_batches inbound_batches_batch_number_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inbound_batches
    ADD CONSTRAINT inbound_batches_batch_number_unique UNIQUE (batch_number);


--
-- Name: inbound_batches inbound_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inbound_batches
    ADD CONSTRAINT inbound_batches_pkey PRIMARY KEY (id);


--
-- Name: internal_transfer_items internal_transfer_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.internal_transfer_items
    ADD CONSTRAINT internal_transfer_items_pkey PRIMARY KEY (id);


--
-- Name: internal_transfers internal_transfers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.internal_transfers
    ADD CONSTRAINT internal_transfers_pkey PRIMARY KEY (id);


--
-- Name: internal_transfers internal_transfers_transfer_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.internal_transfers
    ADD CONSTRAINT internal_transfers_transfer_code_unique UNIQUE (transfer_code);


--
-- Name: inventory_settings inventory_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_settings
    ADD CONSTRAINT inventory_settings_pkey PRIMARY KEY (id);


--
-- Name: inventory_settings inventory_settings_product_id_warehouse_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_settings
    ADD CONSTRAINT inventory_settings_product_id_warehouse_id_unique UNIQUE (product_id, warehouse_id);


--
-- Name: job_batches job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- Name: languages languages_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.languages
    ADD CONSTRAINT languages_code_unique UNIQUE (code);


--
-- Name: languages languages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.languages
    ADD CONSTRAINT languages_pkey PRIMARY KEY (id);


--
-- Name: lead_activities lead_activities_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lead_activities
    ADD CONSTRAINT lead_activities_pkey PRIMARY KEY (id);


--
-- Name: lead_score_histories lead_score_histories_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lead_score_histories
    ADD CONSTRAINT lead_score_histories_pkey PRIMARY KEY (id);


--
-- Name: leads leads_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leads
    ADD CONSTRAINT leads_pkey PRIMARY KEY (id);


--
-- Name: loyalty_accounts loyalty_accounts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.loyalty_accounts
    ADD CONSTRAINT loyalty_accounts_pkey PRIMARY KEY (id);


--
-- Name: loyalty_transactions loyalty_transactions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.loyalty_transactions
    ADD CONSTRAINT loyalty_transactions_pkey PRIMARY KEY (id);


--
-- Name: marketing_automations marketing_automations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.marketing_automations
    ADD CONSTRAINT marketing_automations_pkey PRIMARY KEY (id);


--
-- Name: marketing_kpis marketing_kpis_date_channel_campaign_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.marketing_kpis
    ADD CONSTRAINT marketing_kpis_date_channel_campaign_id_unique UNIQUE (date, channel, campaign_id);


--
-- Name: marketing_kpis marketing_kpis_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.marketing_kpis
    ADD CONSTRAINT marketing_kpis_pkey PRIMARY KEY (id);


--
-- Name: marketing_sources marketing_sources_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.marketing_sources
    ADD CONSTRAINT marketing_sources_pkey PRIMARY KEY (id);


--
-- Name: membership_tiers membership_tiers_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.membership_tiers
    ADD CONSTRAINT membership_tiers_code_unique UNIQUE (code);


--
-- Name: membership_tiers membership_tiers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.membership_tiers
    ADD CONSTRAINT membership_tiers_pkey PRIMARY KEY (id);


--
-- Name: message_attachments message_attachments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.message_attachments
    ADD CONSTRAINT message_attachments_pkey PRIMARY KEY (id);


--
-- Name: message_reads message_reads_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.message_reads
    ADD CONSTRAINT message_reads_pkey PRIMARY KEY (message_id, user_id);


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (id);


--
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (id);


--
-- Name: orders orders_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_code_unique UNIQUE (code);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (email);


--
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (id);


--
-- Name: permissions permissions_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_code_unique UNIQUE (code);


--
-- Name: permissions permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_pkey PRIMARY KEY (id);


--
-- Name: picking_list_items picking_list_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.picking_list_items
    ADD CONSTRAINT picking_list_items_pkey PRIMARY KEY (id);


--
-- Name: picking_lists picking_lists_picking_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.picking_lists
    ADD CONSTRAINT picking_lists_picking_code_unique UNIQUE (picking_code);


--
-- Name: picking_lists picking_lists_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.picking_lists
    ADD CONSTRAINT picking_lists_pkey PRIMARY KEY (id);


--
-- Name: point_transactions point_transactions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.point_transactions
    ADD CONSTRAINT point_transactions_pkey PRIMARY KEY (id);


--
-- Name: product_cost_history product_cost_history_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_cost_history
    ADD CONSTRAINT product_cost_history_pkey PRIMARY KEY (id);


--
-- Name: product_costs product_costs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_costs
    ADD CONSTRAINT product_costs_pkey PRIMARY KEY (id);


--
-- Name: product_costs product_costs_product_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_costs
    ADD CONSTRAINT product_costs_product_id_unique UNIQUE (product_id);


--
-- Name: product_images product_images_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_images
    ADD CONSTRAINT product_images_pkey PRIMARY KEY (id);


--
-- Name: product_supplier product_supplier_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_supplier
    ADD CONSTRAINT product_supplier_pkey PRIMARY KEY (id);


--
-- Name: product_supplier product_supplier_product_id_supplier_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_supplier
    ADD CONSTRAINT product_supplier_product_id_supplier_id_unique UNIQUE (product_id, supplier_id);


--
-- Name: product_variants product_variants_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_variants
    ADD CONSTRAINT product_variants_pkey PRIMARY KEY (id);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- Name: products products_slug_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_slug_unique UNIQUE (slug);


--
-- Name: promotion_items promotion_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.promotion_items
    ADD CONSTRAINT promotion_items_pkey PRIMARY KEY (id);


--
-- Name: promotions promotions_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.promotions
    ADD CONSTRAINT promotions_code_unique UNIQUE (code);


--
-- Name: promotions promotions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.promotions
    ADD CONSTRAINT promotions_pkey PRIMARY KEY (id);


--
-- Name: purchase_requests purchase_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchase_requests
    ADD CONSTRAINT purchase_requests_pkey PRIMARY KEY (id);


--
-- Name: purchase_requests purchase_requests_request_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchase_requests
    ADD CONSTRAINT purchase_requests_request_code_unique UNIQUE (request_code);


--
-- Name: quality_checks quality_checks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quality_checks
    ADD CONSTRAINT quality_checks_pkey PRIMARY KEY (id);


--
-- Name: quotation_items quotation_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quotation_items
    ADD CONSTRAINT quotation_items_pkey PRIMARY KEY (id);


--
-- Name: quotations quotations_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quotations
    ADD CONSTRAINT quotations_code_unique UNIQUE (code);


--
-- Name: quotations quotations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quotations
    ADD CONSTRAINT quotations_pkey PRIMARY KEY (id);


--
-- Name: return_items return_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.return_items
    ADD CONSTRAINT return_items_pkey PRIMARY KEY (id);


--
-- Name: returns returns_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.returns
    ADD CONSTRAINT returns_pkey PRIMARY KEY (id);


--
-- Name: returns returns_return_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.returns
    ADD CONSTRAINT returns_return_code_unique UNIQUE (return_code);


--
-- Name: reviews reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (id);


--
-- Name: rights rights_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rights
    ADD CONSTRAINT rights_pkey PRIMARY KEY (id);


--
-- Name: role_permissions role_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_pkey PRIMARY KEY (id);


--
-- Name: role_permissions role_permissions_role_id_permission_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_role_id_permission_id_unique UNIQUE (role_id, permission_id);


--
-- Name: role_right role_right_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_right
    ADD CONSTRAINT role_right_pkey PRIMARY KEY (id);


--
-- Name: role_right role_right_role_id_right_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_right
    ADD CONSTRAINT role_right_role_id_right_id_unique UNIQUE (role_id, right_id);


--
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- Name: segment_customers segment_customers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment_customers
    ADD CONSTRAINT segment_customers_pkey PRIMARY KEY (id);


--
-- Name: segment_customers segment_customers_segment_id_user_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment_customers
    ADD CONSTRAINT segment_customers_segment_id_user_id_unique UNIQUE (segment_id, user_id);


--
-- Name: segment_histories segment_histories_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment_histories
    ADD CONSTRAINT segment_histories_pkey PRIMARY KEY (id);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: settings settings_group_key_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.settings
    ADD CONSTRAINT settings_group_key_unique UNIQUE ("group", key);


--
-- Name: settings settings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.settings
    ADD CONSTRAINT settings_pkey PRIMARY KEY (id);


--
-- Name: shipments shipments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT shipments_pkey PRIMARY KEY (id);


--
-- Name: shipments shipments_tracking_number_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT shipments_tracking_number_unique UNIQUE (tracking_number);


--
-- Name: shipping_partners shipping_partners_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipping_partners
    ADD CONSTRAINT shipping_partners_code_unique UNIQUE (code);


--
-- Name: shipping_partners shipping_partners_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipping_partners
    ADD CONSTRAINT shipping_partners_pkey PRIMARY KEY (id);


--
-- Name: inventory_logs stock_movements_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_logs
    ADD CONSTRAINT stock_movements_pkey PRIMARY KEY (id);


--
-- Name: stocks stocks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocks
    ADD CONSTRAINT stocks_pkey PRIMARY KEY (id);


--
-- Name: stocks stocks_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocks
    ADD CONSTRAINT stocks_unique UNIQUE (warehouse_id, product_id, product_variant_id);


--
-- Name: stocktake_items stocktake_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocktake_items
    ADD CONSTRAINT stocktake_items_pkey PRIMARY KEY (id);


--
-- Name: stocktake_items stocktake_items_stocktake_id_product_id_batch_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocktake_items
    ADD CONSTRAINT stocktake_items_stocktake_id_product_id_batch_id_unique UNIQUE (stocktake_id, product_id, batch_id);


--
-- Name: stocktakes stocktakes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocktakes
    ADD CONSTRAINT stocktakes_pkey PRIMARY KEY (id);


--
-- Name: stocktakes stocktakes_stocktake_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocktakes
    ADD CONSTRAINT stocktakes_stocktake_code_unique UNIQUE (stocktake_code);


--
-- Name: suppliers suppliers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_pkey PRIMARY KEY (id);


--
-- Name: tasks tasks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_pkey PRIMARY KEY (id);


--
-- Name: translations translations_group_key_locale_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.translations
    ADD CONSTRAINT translations_group_key_locale_unique UNIQUE ("group", key, locale);


--
-- Name: translations translations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.translations
    ADD CONSTRAINT translations_pkey PRIMARY KEY (id);


--
-- Name: user_accesses user_accesses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_accesses
    ADD CONSTRAINT user_accesses_pkey PRIMARY KEY (id);


--
-- Name: user_right user_right_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_right
    ADD CONSTRAINT user_right_pkey PRIMARY KEY (id);


--
-- Name: user_right user_right_user_id_right_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_right
    ADD CONSTRAINT user_right_user_id_right_id_unique UNIQUE (user_id, right_id);


--
-- Name: user_role user_role_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_role
    ADD CONSTRAINT user_role_pkey PRIMARY KEY (id);


--
-- Name: user_role user_role_user_id_role_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_role
    ADD CONSTRAINT user_role_user_id_role_id_unique UNIQUE (user_id, role_id);


--
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: warehouses warehouses_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.warehouses
    ADD CONSTRAINT warehouses_code_unique UNIQUE (code);


--
-- Name: warehouses warehouses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.warehouses
    ADD CONSTRAINT warehouses_pkey PRIMARY KEY (id);


--
-- Name: warranties warranties_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.warranties
    ADD CONSTRAINT warranties_pkey PRIMARY KEY (id);


--
-- Name: warranties warranties_warranty_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.warranties
    ADD CONSTRAINT warranties_warranty_code_unique UNIQUE (warranty_code);


--
-- Name: warranty_claims warranty_claims_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.warranty_claims
    ADD CONSTRAINT warranty_claims_pkey PRIMARY KEY (id);


--
-- Name: wishlist_items wishlist_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wishlist_items
    ADD CONSTRAINT wishlist_items_pkey PRIMARY KEY (id);


--
-- Name: wishlist_items wishlist_items_user_id_product_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wishlist_items
    ADD CONSTRAINT wishlist_items_user_id_product_id_unique UNIQUE (user_id, product_id);


--
-- Name: account_payables_reference_type_reference_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX account_payables_reference_type_reference_id_index ON public.account_payables USING btree (reference_type, reference_id);


--
-- Name: account_payables_supplier_id_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX account_payables_supplier_id_status_index ON public.account_payables USING btree (supplier_id, status);


--
-- Name: account_receivables_customer_id_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX account_receivables_customer_id_status_index ON public.account_receivables USING btree (customer_id, status);


--
-- Name: account_receivables_due_date_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX account_receivables_due_date_status_index ON public.account_receivables USING btree (due_date, status);


--
-- Name: api_logs_created_at_status_code_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX api_logs_created_at_status_code_index ON public.api_logs USING btree (created_at, status_code);


--
-- Name: attribution_touchpoints_order_id_touchpoint_position_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX attribution_touchpoints_order_id_touchpoint_position_index ON public.attribution_touchpoints USING btree (order_id, touchpoint_position);


--
-- Name: attribution_touchpoints_source_medium_campaign_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX attribution_touchpoints_source_medium_campaign_index ON public.attribution_touchpoints USING btree (source, medium, campaign);


--
-- Name: attribution_touchpoints_user_id_occurred_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX attribution_touchpoints_user_id_occurred_at_index ON public.attribution_touchpoints USING btree (user_id, occurred_at);


--
-- Name: audit_logs_model_type_model_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX audit_logs_model_type_model_id_index ON public.audit_logs USING btree (model_type, model_id);


--
-- Name: audit_logs_module_created_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX audit_logs_module_created_at_index ON public.audit_logs USING btree (module, created_at);


--
-- Name: audit_logs_user_id_created_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX audit_logs_user_id_created_at_index ON public.audit_logs USING btree (user_id, created_at);


--
-- Name: batches_product_id_expiry_date_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX batches_product_id_expiry_date_index ON public.batches USING btree (product_id, expiry_date);


--
-- Name: batches_warehouse_id_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX batches_warehouse_id_status_index ON public.batches USING btree (warehouse_id, status);


--
-- Name: carts_session_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX carts_session_id_index ON public.carts USING btree (session_id);


--
-- Name: categories_is_active_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX categories_is_active_index ON public.categories USING btree (is_active);


--
-- Name: content_translations_locale_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX content_translations_locale_index ON public.content_translations USING btree (locale);


--
-- Name: content_translations_translatable_type_translatable_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX content_translations_translatable_type_translatable_id_index ON public.content_translations USING btree (translatable_type, translatable_id);


--
-- Name: conversation_user_user_id_is_pinned_updated_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX conversation_user_user_id_is_pinned_updated_at_index ON public.conversation_user USING btree (user_id, is_pinned, updated_at);


--
-- Name: conversations_type_created_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX conversations_type_created_at_index ON public.conversations USING btree (type, created_at);


--
-- Name: coupon_usages_coupon_id_used_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX coupon_usages_coupon_id_used_at_index ON public.coupon_usages USING btree (coupon_id, used_at);


--
-- Name: coupon_usages_user_id_coupon_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX coupon_usages_user_id_coupon_id_index ON public.coupon_usages USING btree (user_id, coupon_id);


--
-- Name: coupons_code_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX coupons_code_index ON public.coupons USING btree (code);


--
-- Name: coupons_is_active_valid_from_valid_to_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX coupons_is_active_valid_from_valid_to_index ON public.coupons USING btree (is_active, valid_from, valid_to);


--
-- Name: customer_segments_is_active_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX customer_segments_is_active_index ON public.customer_segments USING btree (is_active);


--
-- Name: customer_segments_type_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX customer_segments_type_index ON public.customer_segments USING btree (type);


--
-- Name: customer_value_tracking_clv_predicted_is_churned_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX customer_value_tracking_clv_predicted_is_churned_index ON public.customer_value_tracking USING btree (clv_predicted, is_churned);


--
-- Name: debt_payments_debt_type_debt_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX debt_payments_debt_type_debt_id_index ON public.debt_payments USING btree (debt_type, debt_id);


--
-- Name: employees_department_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employees_department_index ON public.employees USING btree (department);


--
-- Name: employees_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employees_status_index ON public.employees USING btree (status);


--
-- Name: expenses_category_id_expense_date_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX expenses_category_id_expense_date_index ON public.expenses USING btree (category_id, expense_date);


--
-- Name: expenses_expense_date_type_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX expenses_expense_date_type_index ON public.expenses USING btree (expense_date, type);


--
-- Name: finance_transactions_fund_id_transaction_date_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX finance_transactions_fund_id_transaction_date_index ON public.finance_transactions USING btree (fund_id, transaction_date);


--
-- Name: finance_transactions_reference_type_reference_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX finance_transactions_reference_type_reference_id_index ON public.finance_transactions USING btree (reference_type, reference_id);


--
-- Name: friendships_friend_id_status_created_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX friendships_friend_id_status_created_at_index ON public.friendships USING btree (friend_id, status, created_at);


--
-- Name: friendships_user_id_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX friendships_user_id_status_index ON public.friendships USING btree (user_id, status);


--
-- Name: guest_chat_sessions_status_last_activity_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX guest_chat_sessions_status_last_activity_at_index ON public.guest_chat_sessions USING btree (status, last_activity_at);


--
-- Name: idx_messages_conv_created; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_messages_conv_created ON public.messages USING btree (conversation_id, created_at, id);


--
-- Name: idx_notifications_user_unread; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notifications_user_unread ON public.notifications USING btree (user_id, read_at, created_at);


--
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- Name: languages_code_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX languages_code_index ON public.languages USING btree (code);


--
-- Name: languages_is_active_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX languages_is_active_index ON public.languages USING btree (is_active);


--
-- Name: lead_activities_lead_id_created_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX lead_activities_lead_id_created_at_index ON public.lead_activities USING btree (lead_id, created_at);


--
-- Name: lead_activities_type_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX lead_activities_type_index ON public.lead_activities USING btree (type);


--
-- Name: lead_score_histories_lead_id_changed_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX lead_score_histories_lead_id_changed_at_index ON public.lead_score_histories USING btree (lead_id, changed_at);


--
-- Name: leads_email_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX leads_email_index ON public.leads USING btree (email);


--
-- Name: leads_phone_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX leads_phone_index ON public.leads USING btree (phone);


--
-- Name: leads_score_temperature_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX leads_score_temperature_index ON public.leads USING btree (score, temperature);


--
-- Name: leads_status_assigned_to_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX leads_status_assigned_to_index ON public.leads USING btree (status, assigned_to);


--
-- Name: marketing_kpis_date_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX marketing_kpis_date_index ON public.marketing_kpis USING btree (date);


--
-- Name: marketing_sources_utm_source_utm_medium_utm_campaign_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX marketing_sources_utm_source_utm_medium_utm_campaign_index ON public.marketing_sources USING btree (utm_source, utm_medium, utm_campaign);


--
-- Name: message_attachments_message_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX message_attachments_message_id_index ON public.message_attachments USING btree (message_id);


--
-- Name: messages_user_id_created_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX messages_user_id_created_at_index ON public.messages USING btree (user_id, created_at);


--
-- Name: notifications_notifiable_type_notifiable_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX notifications_notifiable_type_notifiable_id_index ON public.notifications USING btree (notifiable_type, notifiable_id);


--
-- Name: orders_created_at_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX orders_created_at_status_index ON public.orders USING btree (created_at, status);


--
-- Name: orders_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX orders_status_index ON public.orders USING btree (status);


--
-- Name: orders_user_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX orders_user_id_index ON public.orders USING btree (user_id);


--
-- Name: permissions_module_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX permissions_module_index ON public.permissions USING btree (module);


--
-- Name: point_transactions_user_id_created_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX point_transactions_user_id_created_at_index ON public.point_transactions USING btree (user_id, created_at);


--
-- Name: product_cost_history_product_id_created_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX product_cost_history_product_id_created_at_index ON public.product_cost_history USING btree (product_id, created_at);


--
-- Name: products_category_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX products_category_id_index ON public.products USING btree (category_id);


--
-- Name: products_is_active_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX products_is_active_index ON public.products USING btree (is_active);


--
-- Name: products_published_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX products_published_at_index ON public.products USING btree (published_at);


--
-- Name: products_supplier_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX products_supplier_id_index ON public.products USING btree (supplier_id);


--
-- Name: quotations_customer_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX quotations_customer_id_index ON public.quotations USING btree (customer_id);


--
-- Name: quotations_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX quotations_status_index ON public.quotations USING btree (status);


--
-- Name: quotations_valid_until_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX quotations_valid_until_index ON public.quotations USING btree (valid_until);


--
-- Name: segment_customers_user_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX segment_customers_user_id_index ON public.segment_customers USING btree (user_id);


--
-- Name: segment_histories_segment_id_calculated_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX segment_histories_segment_id_calculated_at_index ON public.segment_histories USING btree (segment_id, calculated_at);


--
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- Name: settings_group_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX settings_group_index ON public.settings USING btree ("group");


--
-- Name: tasks_assignee_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX tasks_assignee_id_index ON public.tasks USING btree (assignee_id);


--
-- Name: tasks_due_date_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX tasks_due_date_index ON public.tasks USING btree (due_date);


--
-- Name: tasks_priority_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX tasks_priority_index ON public.tasks USING btree (priority);


--
-- Name: tasks_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX tasks_status_index ON public.tasks USING btree (status);


--
-- Name: translations_group_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX translations_group_index ON public.translations USING btree ("group");


--
-- Name: translations_is_active_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX translations_is_active_index ON public.translations USING btree (is_active);


--
-- Name: translations_locale_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX translations_locale_index ON public.translations USING btree (locale);


--
-- Name: account_payables account_payables_supplier_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.account_payables
    ADD CONSTRAINT account_payables_supplier_id_foreign FOREIGN KEY (supplier_id) REFERENCES public.suppliers(id) ON DELETE SET NULL;


--
-- Name: account_receivables account_receivables_customer_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.account_receivables
    ADD CONSTRAINT account_receivables_customer_id_foreign FOREIGN KEY (customer_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: account_receivables account_receivables_order_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.account_receivables
    ADD CONSTRAINT account_receivables_order_id_foreign FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: api_logs api_logs_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.api_logs
    ADD CONSTRAINT api_logs_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: appointments appointments_customer_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.appointments
    ADD CONSTRAINT appointments_customer_id_foreign FOREIGN KEY (customer_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: appointments appointments_staff_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.appointments
    ADD CONSTRAINT appointments_staff_id_foreign FOREIGN KEY (staff_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: attendances attendances_employee_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendances
    ADD CONSTRAINT attendances_employee_id_foreign FOREIGN KEY (employee_id) REFERENCES public.employees(id) ON DELETE CASCADE;


--
-- Name: attribution_touchpoints attribution_touchpoints_order_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attribution_touchpoints
    ADD CONSTRAINT attribution_touchpoints_order_id_foreign FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE SET NULL;


--
-- Name: attribution_touchpoints attribution_touchpoints_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attribution_touchpoints
    ADD CONSTRAINT attribution_touchpoints_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: audit_logs audit_logs_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_logs
    ADD CONSTRAINT audit_logs_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: batches batches_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.batches
    ADD CONSTRAINT batches_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: batches batches_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.batches
    ADD CONSTRAINT batches_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: batches batches_supplier_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.batches
    ADD CONSTRAINT batches_supplier_id_foreign FOREIGN KEY (supplier_id) REFERENCES public.suppliers(id) ON DELETE SET NULL;


--
-- Name: batches batches_warehouse_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.batches
    ADD CONSTRAINT batches_warehouse_id_foreign FOREIGN KEY (warehouse_id) REFERENCES public.warehouses(id) ON DELETE SET NULL;


--
-- Name: cart_items cart_items_cart_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cart_items
    ADD CONSTRAINT cart_items_cart_id_foreign FOREIGN KEY (cart_id) REFERENCES public.carts(id) ON DELETE CASCADE;


--
-- Name: cart_items cart_items_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cart_items
    ADD CONSTRAINT cart_items_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: cart_items cart_items_product_variant_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cart_items
    ADD CONSTRAINT cart_items_product_variant_id_foreign FOREIGN KEY (product_variant_id) REFERENCES public.product_variants(id) ON DELETE SET NULL;


--
-- Name: carts carts_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.carts
    ADD CONSTRAINT carts_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: categories categories_parent_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_parent_id_foreign FOREIGN KEY (parent_id) REFERENCES public.categories(id) ON DELETE SET NULL;


--
-- Name: cod_reconciliation_items cod_reconciliation_items_order_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cod_reconciliation_items
    ADD CONSTRAINT cod_reconciliation_items_order_id_foreign FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: cod_reconciliation_items cod_reconciliation_items_reconciliation_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cod_reconciliation_items
    ADD CONSTRAINT cod_reconciliation_items_reconciliation_id_foreign FOREIGN KEY (reconciliation_id) REFERENCES public.cod_reconciliations(id) ON DELETE CASCADE;


--
-- Name: cod_reconciliations cod_reconciliations_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cod_reconciliations
    ADD CONSTRAINT cod_reconciliations_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: conversation_user conversation_user_conversation_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversation_user
    ADD CONSTRAINT conversation_user_conversation_id_foreign FOREIGN KEY (conversation_id) REFERENCES public.conversations(id) ON DELETE CASCADE;


--
-- Name: conversation_user conversation_user_last_read_message_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversation_user
    ADD CONSTRAINT conversation_user_last_read_message_id_foreign FOREIGN KEY (last_read_message_id) REFERENCES public.messages(id) ON DELETE SET NULL;


--
-- Name: conversation_user conversation_user_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversation_user
    ADD CONSTRAINT conversation_user_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: conversations conversations_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversations
    ADD CONSTRAINT conversations_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id);


--
-- Name: coupon_generation_batches coupon_generation_batches_generated_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coupon_generation_batches
    ADD CONSTRAINT coupon_generation_batches_generated_by_foreign FOREIGN KEY (generated_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: coupon_usages coupon_usages_coupon_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coupon_usages
    ADD CONSTRAINT coupon_usages_coupon_id_foreign FOREIGN KEY (coupon_id) REFERENCES public.coupons(id) ON DELETE CASCADE;


--
-- Name: coupon_usages coupon_usages_order_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coupon_usages
    ADD CONSTRAINT coupon_usages_order_id_foreign FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE SET NULL;


--
-- Name: coupon_usages coupon_usages_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coupon_usages
    ADD CONSTRAINT coupon_usages_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: coupons coupons_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coupons
    ADD CONSTRAINT coupons_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: customer_memberships customer_memberships_tier_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_memberships
    ADD CONSTRAINT customer_memberships_tier_id_foreign FOREIGN KEY (tier_id) REFERENCES public.membership_tiers(id) ON DELETE CASCADE;


--
-- Name: customer_memberships customer_memberships_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_memberships
    ADD CONSTRAINT customer_memberships_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: customer_points customer_points_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_points
    ADD CONSTRAINT customer_points_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: customer_segments customer_segments_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_segments
    ADD CONSTRAINT customer_segments_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: customer_value_tracking customer_value_tracking_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_value_tracking
    ADD CONSTRAINT customer_value_tracking_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: debt_payments debt_payments_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.debt_payments
    ADD CONSTRAINT debt_payments_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: debt_payments debt_payments_finance_transaction_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.debt_payments
    ADD CONSTRAINT debt_payments_finance_transaction_id_foreign FOREIGN KEY (finance_transaction_id) REFERENCES public.finance_transactions(id) ON DELETE SET NULL;


--
-- Name: email_campaigns email_campaigns_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.email_campaigns
    ADD CONSTRAINT email_campaigns_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: employee_kpis employee_kpis_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_kpis
    ADD CONSTRAINT employee_kpis_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: employees employees_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: expenses expenses_approved_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.expenses
    ADD CONSTRAINT expenses_approved_by_foreign FOREIGN KEY (approved_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: expenses expenses_category_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.expenses
    ADD CONSTRAINT expenses_category_id_foreign FOREIGN KEY (category_id) REFERENCES public.expense_categories(id) ON DELETE CASCADE;


--
-- Name: expenses expenses_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.expenses
    ADD CONSTRAINT expenses_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: expenses expenses_warehouse_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.expenses
    ADD CONSTRAINT expenses_warehouse_id_foreign FOREIGN KEY (warehouse_id) REFERENCES public.warehouses(id) ON DELETE SET NULL;


--
-- Name: finance_transactions finance_transactions_approved_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.finance_transactions
    ADD CONSTRAINT finance_transactions_approved_by_foreign FOREIGN KEY (approved_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: finance_transactions finance_transactions_category_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.finance_transactions
    ADD CONSTRAINT finance_transactions_category_id_foreign FOREIGN KEY (category_id) REFERENCES public.expense_categories(id) ON DELETE SET NULL;


--
-- Name: finance_transactions finance_transactions_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.finance_transactions
    ADD CONSTRAINT finance_transactions_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: finance_transactions finance_transactions_fund_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.finance_transactions
    ADD CONSTRAINT finance_transactions_fund_id_foreign FOREIGN KEY (fund_id) REFERENCES public.funds(id) ON DELETE CASCADE;


--
-- Name: finance_transactions finance_transactions_warehouse_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.finance_transactions
    ADD CONSTRAINT finance_transactions_warehouse_id_foreign FOREIGN KEY (warehouse_id) REFERENCES public.warehouses(id) ON DELETE SET NULL;


--
-- Name: friendships friendships_friend_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.friendships
    ADD CONSTRAINT friendships_friend_id_foreign FOREIGN KEY (friend_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: friendships friendships_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.friendships
    ADD CONSTRAINT friendships_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: guest_chat_sessions guest_chat_sessions_assigned_staff_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.guest_chat_sessions
    ADD CONSTRAINT guest_chat_sessions_assigned_staff_id_foreign FOREIGN KEY (assigned_staff_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: guest_chat_sessions guest_chat_sessions_conversation_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.guest_chat_sessions
    ADD CONSTRAINT guest_chat_sessions_conversation_id_foreign FOREIGN KEY (conversation_id) REFERENCES public.conversations(id) ON DELETE CASCADE;


--
-- Name: inbound_batch_items inbound_batch_items_inbound_batch_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inbound_batch_items
    ADD CONSTRAINT inbound_batch_items_inbound_batch_id_foreign FOREIGN KEY (inbound_batch_id) REFERENCES public.inbound_batches(id) ON DELETE CASCADE;


--
-- Name: inbound_batch_items inbound_batch_items_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inbound_batch_items
    ADD CONSTRAINT inbound_batch_items_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: inbound_batch_items inbound_batch_items_product_variant_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inbound_batch_items
    ADD CONSTRAINT inbound_batch_items_product_variant_id_foreign FOREIGN KEY (product_variant_id) REFERENCES public.product_variants(id) ON DELETE SET NULL;


--
-- Name: inbound_batches inbound_batches_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inbound_batches
    ADD CONSTRAINT inbound_batches_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: inbound_batches inbound_batches_supplier_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inbound_batches
    ADD CONSTRAINT inbound_batches_supplier_id_foreign FOREIGN KEY (supplier_id) REFERENCES public.suppliers(id) ON DELETE CASCADE;


--
-- Name: inbound_batches inbound_batches_warehouse_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inbound_batches
    ADD CONSTRAINT inbound_batches_warehouse_id_foreign FOREIGN KEY (warehouse_id) REFERENCES public.warehouses(id) ON DELETE CASCADE;


--
-- Name: internal_transfer_items internal_transfer_items_batch_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.internal_transfer_items
    ADD CONSTRAINT internal_transfer_items_batch_id_foreign FOREIGN KEY (batch_id) REFERENCES public.batches(id) ON DELETE SET NULL;


--
-- Name: internal_transfer_items internal_transfer_items_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.internal_transfer_items
    ADD CONSTRAINT internal_transfer_items_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: internal_transfer_items internal_transfer_items_transfer_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.internal_transfer_items
    ADD CONSTRAINT internal_transfer_items_transfer_id_foreign FOREIGN KEY (transfer_id) REFERENCES public.internal_transfers(id) ON DELETE CASCADE;


--
-- Name: internal_transfers internal_transfers_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.internal_transfers
    ADD CONSTRAINT internal_transfers_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: internal_transfers internal_transfers_from_warehouse_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.internal_transfers
    ADD CONSTRAINT internal_transfers_from_warehouse_id_foreign FOREIGN KEY (from_warehouse_id) REFERENCES public.warehouses(id) ON DELETE CASCADE;


--
-- Name: internal_transfers internal_transfers_received_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.internal_transfers
    ADD CONSTRAINT internal_transfers_received_by_foreign FOREIGN KEY (received_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: internal_transfers internal_transfers_shipped_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.internal_transfers
    ADD CONSTRAINT internal_transfers_shipped_by_foreign FOREIGN KEY (shipped_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: internal_transfers internal_transfers_to_warehouse_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.internal_transfers
    ADD CONSTRAINT internal_transfers_to_warehouse_id_foreign FOREIGN KEY (to_warehouse_id) REFERENCES public.warehouses(id) ON DELETE CASCADE;


--
-- Name: inventory_logs inventory_logs_inbound_batch_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_logs
    ADD CONSTRAINT inventory_logs_inbound_batch_id_foreign FOREIGN KEY (inbound_batch_id) REFERENCES public.inbound_batches(id) ON DELETE SET NULL;


--
-- Name: inventory_logs inventory_logs_quality_check_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_logs
    ADD CONSTRAINT inventory_logs_quality_check_id_foreign FOREIGN KEY (quality_check_id) REFERENCES public.quality_checks(id) ON DELETE SET NULL;


--
-- Name: inventory_logs inventory_logs_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_logs
    ADD CONSTRAINT inventory_logs_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: inventory_settings inventory_settings_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_settings
    ADD CONSTRAINT inventory_settings_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: inventory_settings inventory_settings_warehouse_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_settings
    ADD CONSTRAINT inventory_settings_warehouse_id_foreign FOREIGN KEY (warehouse_id) REFERENCES public.warehouses(id) ON DELETE SET NULL;


--
-- Name: lead_activities lead_activities_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lead_activities
    ADD CONSTRAINT lead_activities_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: lead_activities lead_activities_lead_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lead_activities
    ADD CONSTRAINT lead_activities_lead_id_foreign FOREIGN KEY (lead_id) REFERENCES public.leads(id) ON DELETE CASCADE;


--
-- Name: lead_score_histories lead_score_histories_lead_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lead_score_histories
    ADD CONSTRAINT lead_score_histories_lead_id_foreign FOREIGN KEY (lead_id) REFERENCES public.leads(id) ON DELETE CASCADE;


--
-- Name: leads leads_assigned_to_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leads
    ADD CONSTRAINT leads_assigned_to_foreign FOREIGN KEY (assigned_to) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: leads leads_converted_order_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leads
    ADD CONSTRAINT leads_converted_order_id_foreign FOREIGN KEY (converted_order_id) REFERENCES public.orders(id) ON DELETE SET NULL;


--
-- Name: leads leads_converted_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leads
    ADD CONSTRAINT leads_converted_user_id_foreign FOREIGN KEY (converted_user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: loyalty_accounts loyalty_accounts_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.loyalty_accounts
    ADD CONSTRAINT loyalty_accounts_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: loyalty_transactions loyalty_transactions_loyalty_account_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.loyalty_transactions
    ADD CONSTRAINT loyalty_transactions_loyalty_account_id_foreign FOREIGN KEY (loyalty_account_id) REFERENCES public.loyalty_accounts(id) ON DELETE CASCADE;


--
-- Name: marketing_automations marketing_automations_email_template_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.marketing_automations
    ADD CONSTRAINT marketing_automations_email_template_id_foreign FOREIGN KEY (email_template_id) REFERENCES public.email_templates(id) ON DELETE SET NULL;


--
-- Name: marketing_kpis marketing_kpis_campaign_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.marketing_kpis
    ADD CONSTRAINT marketing_kpis_campaign_id_foreign FOREIGN KEY (campaign_id) REFERENCES public.email_campaigns(id) ON DELETE SET NULL;


--
-- Name: message_attachments message_attachments_message_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.message_attachments
    ADD CONSTRAINT message_attachments_message_id_foreign FOREIGN KEY (message_id) REFERENCES public.messages(id) ON DELETE CASCADE;


--
-- Name: message_reads message_reads_message_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.message_reads
    ADD CONSTRAINT message_reads_message_id_foreign FOREIGN KEY (message_id) REFERENCES public.messages(id) ON DELETE CASCADE;


--
-- Name: message_reads message_reads_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.message_reads
    ADD CONSTRAINT message_reads_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: messages messages_conversation_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_conversation_id_foreign FOREIGN KEY (conversation_id) REFERENCES public.conversations(id) ON DELETE CASCADE;


--
-- Name: messages messages_reply_to_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_reply_to_id_foreign FOREIGN KEY (reply_to_id) REFERENCES public.messages(id) ON DELETE SET NULL;


--
-- Name: messages messages_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: notifications notifications_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: order_items order_items_order_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_foreign FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: order_items order_items_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: order_items order_items_product_variant_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_product_variant_id_foreign FOREIGN KEY (product_variant_id) REFERENCES public.product_variants(id) ON DELETE SET NULL;


--
-- Name: orders orders_confirmed_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_confirmed_by_foreign FOREIGN KEY (confirmed_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: orders orders_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: payments payments_order_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_order_id_foreign FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: picking_list_items picking_list_items_batch_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.picking_list_items
    ADD CONSTRAINT picking_list_items_batch_id_foreign FOREIGN KEY (batch_id) REFERENCES public.batches(id) ON DELETE SET NULL;


--
-- Name: picking_list_items picking_list_items_picking_list_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.picking_list_items
    ADD CONSTRAINT picking_list_items_picking_list_id_foreign FOREIGN KEY (picking_list_id) REFERENCES public.picking_lists(id) ON DELETE CASCADE;


--
-- Name: picking_list_items picking_list_items_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.picking_list_items
    ADD CONSTRAINT picking_list_items_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: picking_lists picking_lists_assigned_to_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.picking_lists
    ADD CONSTRAINT picking_lists_assigned_to_foreign FOREIGN KEY (assigned_to) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: picking_lists picking_lists_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.picking_lists
    ADD CONSTRAINT picking_lists_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: picking_lists picking_lists_order_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.picking_lists
    ADD CONSTRAINT picking_lists_order_id_foreign FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: picking_lists picking_lists_warehouse_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.picking_lists
    ADD CONSTRAINT picking_lists_warehouse_id_foreign FOREIGN KEY (warehouse_id) REFERENCES public.warehouses(id) ON DELETE SET NULL;


--
-- Name: point_transactions point_transactions_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.point_transactions
    ADD CONSTRAINT point_transactions_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: point_transactions point_transactions_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.point_transactions
    ADD CONSTRAINT point_transactions_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: product_cost_history product_cost_history_batch_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_cost_history
    ADD CONSTRAINT product_cost_history_batch_id_foreign FOREIGN KEY (batch_id) REFERENCES public.batches(id) ON DELETE SET NULL;


--
-- Name: product_cost_history product_cost_history_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_cost_history
    ADD CONSTRAINT product_cost_history_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: product_cost_history product_cost_history_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_cost_history
    ADD CONSTRAINT product_cost_history_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: product_costs product_costs_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_costs
    ADD CONSTRAINT product_costs_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: product_images product_images_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_images
    ADD CONSTRAINT product_images_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: product_supplier product_supplier_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_supplier
    ADD CONSTRAINT product_supplier_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: product_supplier product_supplier_supplier_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_supplier
    ADD CONSTRAINT product_supplier_supplier_id_foreign FOREIGN KEY (supplier_id) REFERENCES public.suppliers(id) ON DELETE CASCADE;


--
-- Name: product_variants product_variants_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_variants
    ADD CONSTRAINT product_variants_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: products products_category_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_category_id_foreign FOREIGN KEY (category_id) REFERENCES public.categories(id) ON DELETE CASCADE;


--
-- Name: products products_supplier_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_supplier_id_foreign FOREIGN KEY (supplier_id) REFERENCES public.suppliers(id) ON DELETE SET NULL;


--
-- Name: promotion_items promotion_items_category_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.promotion_items
    ADD CONSTRAINT promotion_items_category_id_foreign FOREIGN KEY (category_id) REFERENCES public.categories(id) ON DELETE SET NULL;


--
-- Name: promotion_items promotion_items_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.promotion_items
    ADD CONSTRAINT promotion_items_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE SET NULL;


--
-- Name: promotion_items promotion_items_promotion_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.promotion_items
    ADD CONSTRAINT promotion_items_promotion_id_foreign FOREIGN KEY (promotion_id) REFERENCES public.promotions(id) ON DELETE CASCADE;


--
-- Name: purchase_requests purchase_requests_approved_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchase_requests
    ADD CONSTRAINT purchase_requests_approved_by_foreign FOREIGN KEY (approved_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: purchase_requests purchase_requests_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchase_requests
    ADD CONSTRAINT purchase_requests_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: purchase_requests purchase_requests_requested_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchase_requests
    ADD CONSTRAINT purchase_requests_requested_by_foreign FOREIGN KEY (requested_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: purchase_requests purchase_requests_supplier_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchase_requests
    ADD CONSTRAINT purchase_requests_supplier_id_foreign FOREIGN KEY (supplier_id) REFERENCES public.suppliers(id) ON DELETE SET NULL;


--
-- Name: purchase_requests purchase_requests_warehouse_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchase_requests
    ADD CONSTRAINT purchase_requests_warehouse_id_foreign FOREIGN KEY (warehouse_id) REFERENCES public.warehouses(id) ON DELETE SET NULL;


--
-- Name: quality_checks quality_checks_approved_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quality_checks
    ADD CONSTRAINT quality_checks_approved_by_foreign FOREIGN KEY (approved_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: quality_checks quality_checks_inbound_batch_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quality_checks
    ADD CONSTRAINT quality_checks_inbound_batch_id_foreign FOREIGN KEY (inbound_batch_id) REFERENCES public.inbound_batches(id) ON DELETE CASCADE;


--
-- Name: quality_checks quality_checks_inspector_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quality_checks
    ADD CONSTRAINT quality_checks_inspector_id_foreign FOREIGN KEY (inspector_id) REFERENCES public.users(id);


--
-- Name: quality_checks quality_checks_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quality_checks
    ADD CONSTRAINT quality_checks_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id);


--
-- Name: quality_checks quality_checks_supplier_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quality_checks
    ADD CONSTRAINT quality_checks_supplier_id_foreign FOREIGN KEY (supplier_id) REFERENCES public.suppliers(id);


--
-- Name: quality_checks quality_checks_warehouse_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quality_checks
    ADD CONSTRAINT quality_checks_warehouse_id_foreign FOREIGN KEY (warehouse_id) REFERENCES public.warehouses(id) ON DELETE CASCADE;


--
-- Name: quotation_items quotation_items_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quotation_items
    ADD CONSTRAINT quotation_items_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: quotation_items quotation_items_quotation_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quotation_items
    ADD CONSTRAINT quotation_items_quotation_id_foreign FOREIGN KEY (quotation_id) REFERENCES public.quotations(id) ON DELETE CASCADE;


--
-- Name: quotations quotations_customer_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quotations
    ADD CONSTRAINT quotations_customer_id_foreign FOREIGN KEY (customer_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: quotations quotations_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quotations
    ADD CONSTRAINT quotations_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: return_items return_items_order_item_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.return_items
    ADD CONSTRAINT return_items_order_item_id_foreign FOREIGN KEY (order_item_id) REFERENCES public.order_items(id) ON DELETE SET NULL;


--
-- Name: return_items return_items_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.return_items
    ADD CONSTRAINT return_items_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: return_items return_items_return_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.return_items
    ADD CONSTRAINT return_items_return_id_foreign FOREIGN KEY (return_id) REFERENCES public.returns(id) ON DELETE CASCADE;


--
-- Name: returns returns_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.returns
    ADD CONSTRAINT returns_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: returns returns_customer_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.returns
    ADD CONSTRAINT returns_customer_id_foreign FOREIGN KEY (customer_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: returns returns_order_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.returns
    ADD CONSTRAINT returns_order_id_foreign FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: returns returns_processed_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.returns
    ADD CONSTRAINT returns_processed_by_foreign FOREIGN KEY (processed_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: reviews reviews_parent_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_parent_id_foreign FOREIGN KEY (parent_id) REFERENCES public.reviews(id) ON DELETE CASCADE;


--
-- Name: reviews reviews_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: reviews reviews_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: role_permissions role_permissions_permission_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_permission_id_foreign FOREIGN KEY (permission_id) REFERENCES public.permissions(id) ON DELETE CASCADE;


--
-- Name: role_permissions role_permissions_role_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_role_id_foreign FOREIGN KEY (role_id) REFERENCES public.roles(id) ON DELETE CASCADE;


--
-- Name: role_right role_right_right_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_right
    ADD CONSTRAINT role_right_right_id_foreign FOREIGN KEY (right_id) REFERENCES public.rights(id) ON DELETE CASCADE;


--
-- Name: role_right role_right_role_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_right
    ADD CONSTRAINT role_right_role_id_foreign FOREIGN KEY (role_id) REFERENCES public.roles(id) ON DELETE CASCADE;


--
-- Name: segment_customers segment_customers_segment_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment_customers
    ADD CONSTRAINT segment_customers_segment_id_foreign FOREIGN KEY (segment_id) REFERENCES public.customer_segments(id) ON DELETE CASCADE;


--
-- Name: segment_customers segment_customers_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment_customers
    ADD CONSTRAINT segment_customers_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: segment_histories segment_histories_segment_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment_histories
    ADD CONSTRAINT segment_histories_segment_id_foreign FOREIGN KEY (segment_id) REFERENCES public.customer_segments(id) ON DELETE CASCADE;


--
-- Name: shipments shipments_order_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT shipments_order_id_foreign FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: shipments shipments_shipper_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT shipments_shipper_id_foreign FOREIGN KEY (shipper_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: inventory_logs stock_movements_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_logs
    ADD CONSTRAINT stock_movements_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: inventory_logs stock_movements_product_variant_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_logs
    ADD CONSTRAINT stock_movements_product_variant_id_foreign FOREIGN KEY (product_variant_id) REFERENCES public.product_variants(id) ON DELETE SET NULL;


--
-- Name: inventory_logs stock_movements_warehouse_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_logs
    ADD CONSTRAINT stock_movements_warehouse_id_foreign FOREIGN KEY (warehouse_id) REFERENCES public.warehouses(id) ON DELETE CASCADE;


--
-- Name: stocks stocks_inbound_batch_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocks
    ADD CONSTRAINT stocks_inbound_batch_id_foreign FOREIGN KEY (inbound_batch_id) REFERENCES public.inbound_batches(id) ON DELETE SET NULL;


--
-- Name: stocks stocks_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocks
    ADD CONSTRAINT stocks_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: stocks stocks_product_variant_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocks
    ADD CONSTRAINT stocks_product_variant_id_foreign FOREIGN KEY (product_variant_id) REFERENCES public.product_variants(id) ON DELETE SET NULL;


--
-- Name: stocks stocks_quality_check_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocks
    ADD CONSTRAINT stocks_quality_check_id_foreign FOREIGN KEY (quality_check_id) REFERENCES public.quality_checks(id) ON DELETE SET NULL;


--
-- Name: stocks stocks_warehouse_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocks
    ADD CONSTRAINT stocks_warehouse_id_foreign FOREIGN KEY (warehouse_id) REFERENCES public.warehouses(id) ON DELETE CASCADE;


--
-- Name: stocktake_items stocktake_items_batch_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocktake_items
    ADD CONSTRAINT stocktake_items_batch_id_foreign FOREIGN KEY (batch_id) REFERENCES public.batches(id) ON DELETE SET NULL;


--
-- Name: stocktake_items stocktake_items_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocktake_items
    ADD CONSTRAINT stocktake_items_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: stocktake_items stocktake_items_stocktake_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocktake_items
    ADD CONSTRAINT stocktake_items_stocktake_id_foreign FOREIGN KEY (stocktake_id) REFERENCES public.stocktakes(id) ON DELETE CASCADE;


--
-- Name: stocktakes stocktakes_approved_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocktakes
    ADD CONSTRAINT stocktakes_approved_by_foreign FOREIGN KEY (approved_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: stocktakes stocktakes_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocktakes
    ADD CONSTRAINT stocktakes_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: stocktakes stocktakes_warehouse_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stocktakes
    ADD CONSTRAINT stocktakes_warehouse_id_foreign FOREIGN KEY (warehouse_id) REFERENCES public.warehouses(id) ON DELETE SET NULL;


--
-- Name: tasks tasks_assignee_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_assignee_id_foreign FOREIGN KEY (assignee_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: tasks tasks_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: user_accesses user_accesses_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_accesses
    ADD CONSTRAINT user_accesses_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: user_right user_right_right_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_right
    ADD CONSTRAINT user_right_right_id_foreign FOREIGN KEY (right_id) REFERENCES public.rights(id) ON DELETE CASCADE;


--
-- Name: user_right user_right_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_right
    ADD CONSTRAINT user_right_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: user_role user_role_role_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_role
    ADD CONSTRAINT user_role_role_id_foreign FOREIGN KEY (role_id) REFERENCES public.roles(id) ON DELETE CASCADE;


--
-- Name: user_role user_role_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_role
    ADD CONSTRAINT user_role_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: warranties warranties_customer_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.warranties
    ADD CONSTRAINT warranties_customer_id_foreign FOREIGN KEY (customer_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: warranties warranties_order_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.warranties
    ADD CONSTRAINT warranties_order_id_foreign FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE SET NULL;


--
-- Name: warranties warranties_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.warranties
    ADD CONSTRAINT warranties_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: warranty_claims warranty_claims_handled_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.warranty_claims
    ADD CONSTRAINT warranty_claims_handled_by_foreign FOREIGN KEY (handled_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: warranty_claims warranty_claims_warranty_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.warranty_claims
    ADD CONSTRAINT warranty_claims_warranty_id_foreign FOREIGN KEY (warranty_id) REFERENCES public.warranties(id) ON DELETE CASCADE;


--
-- Name: wishlist_items wishlist_items_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wishlist_items
    ADD CONSTRAINT wishlist_items_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: wishlist_items wishlist_items_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wishlist_items
    ADD CONSTRAINT wishlist_items_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict 5qnalOc8544aeE0bPU5I6CBA2s94AmMcMNf1fIHAlbXsX2Ck0Y8y2QjtzltF2b5

--
-- PostgreSQL database dump
--

\restrict T7ZjKshHpTJfEgCOWRWH7e5qic8Mis8gTA8nn1z2KaIi6cHDtPvZlbdrlaxXSBk

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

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
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.migrations (id, migration, batch) FROM stdin;
1	0001_01_01_000000_create_users_table	1
2	0001_01_01_000001_create_cache_table	1
3	0001_01_01_000002_create_jobs_table	1
4	2024_12_30_100000_create_conversations_table	1
5	2024_12_30_100001_create_messages_table	1
6	2024_12_30_100002_create_friendships_table	1
7	2024_12_30_100003_create_notifications_table	1
8	2024_12_30_200000_create_guest_chat_sessions_table	1
9	2024_12_30_201000_make_messages_user_id_nullable	1
10	2025_12_07_000001_add_language_to_users_table	1
11	2025_12_07_000002_create_languages_table	1
12	2025_12_07_000003_create_translations_table	1
13	2025_12_07_094745_add_audit_columns_to_users_table	1
14	2025_12_19_000001_create_store_tables	1
15	2025_12_19_000002_create_orders_tables	1
16	2025_12_19_000003_create_roles_and_rights_tables	1
17	2025_12_19_000004_create_inventory_tables	1
18	2025_12_19_000005_create_promotions_tables	1
19	2025_12_19_000006_create_wishlists_table	1
20	2025_12_19_000007_create_loyalty_tables	1
21	2025_12_19_000008_create_payments_and_shipments_tables	1
22	2025_12_25_072124_add_reply_fields_to_reviews_table	1
23	2025_12_25_100000_update_warehouse_v2_tables	1
24	2025_12_25_170735_update_products_warehouse_type_enum	1
25	2025_12_25_200000_create_quality_checks_table	1
26	2025_12_25_300000_add_warehousing_fields_to_products_table	1
27	2025_12_26_000001_create_inbound_batches_table	1
28	2025_12_26_000002_update_stocks_for_brd	1
29	2025_12_26_000003_update_quality_checks_for_brd	1
30	2025_12_26_000004_remove_stock_qty_from_products	1
31	2025_12_26_160000_create_warehouse_erp_tables	1
32	2025_12_26_160100_create_finance_erp_tables	1
33	2025_12_26_160200_create_order_management_tables	1
34	2025_12_26_160300_create_crm_marketing_tables	1
35	2025_12_26_160400_create_hr_permissions_tables	1
36	2025_12_27_000001_create_finance_core_tables	1
37	2025_12_27_000002_update_orders_for_brd	1
38	2025_12_27_100000_add_expense_fields_to_finance_transactions	1
39	2025_12_30_000001_create_content_translations_table	1
40	2025_12_30_072255_add_chat_fields_to_users_table	1
41	2025_12_31_004753_add_metadata_to_conversations_table	1
42	2026_01_15_131745_create_quotations_table	1
43	2026_01_15_132107_create_quotation_items_table	1
44	2026_01_18_000001_create_settings_table	1
45	2026_01_18_000002_create_advanced_modules_tables	1
46	2026_01_18_143929_create_email_campaigns_table	1
47	2026_01_18_143938_create_email_templates_table	1
48	2026_01_19_040304_add_new_fields_to_products_table_v2	1
49	2026_01_19_092620_add_is_active_to_categories_table	1
50	2026_01_19_093601_add_image_to_categories_table	1
51	2026_01_20_024241_add_faqs_to_products_table	1
52	2026_01_20_030102_add_variant_fields_to_product_variants_table	1
53	2026_01_21_051047_add_performance_indexes_v1	1
54	2026_01_26_143636_create_audit_logs_table	1
55	2026_01_27_071445_add_extra_settings_to_chat_tables	1
56	2026_01_27_074430_add_last_read_message_id_to_conversation_user_table	1
57	2026_01_28_020854_rename_membership_tiers_spent_to_points	1
58	2026_01_28_022041_increase_membership_tiers_numeric_precision	1
59	2026_01_28_024800_create_marketing_automations_table	1
60	2026_01_28_080000_create_customer_segmentation_tables	1
61	2026_01_28_080100_create_advanced_coupons_tables	1
62	2026_01_28_080200_create_lead_management_tables	1
63	2026_01_28_080300_create_marketing_analytics_tables	1
\.


--
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.migrations_id_seq', 63, true);


--
-- PostgreSQL database dump complete
--

\unrestrict T7ZjKshHpTJfEgCOWRWH7e5qic8Mis8gTA8nn1z2KaIi6cHDtPvZlbdrlaxXSBk

