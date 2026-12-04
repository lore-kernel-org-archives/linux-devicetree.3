Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424879;
	b=zaAEariX4E1onfF4TdUYBR0sW8Z082mHLomqzXgAuPSb/KxhYd3gyUuWmo1/WZwhM9ap
	 o7hcKiy45Y/URgG/8AFtoKloVJK9r4SZDfxBy3TYYYAWhxj/ZIVtpQWBI21W+tFsQtlze
	 PRXoJrH/pWqX4u+tRjTYYahpGtSNI19Bw2dSgLIz+flwH7C0bOA6fAm1lSGi5xExDwc66
	 AlOaGxmsZYYpuhJfHlHuH6v0R3hd7jXX8Q2G4/9OEmqyaA2RSQmGZwR2uXnTCTmK5phrh
	 ssBTTyV3Q6eDgC/naVmAqRFwOYP2DQWjkg8Xs5J8lrjKL+rJNNDtrbS0Zl+DZN0xtiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+/GFTgTACE4qvKF4sWjOGt2V2zv1B9GJqd0es8LrULY=;
	b=a/4iODxOmT+ID3kf3ifOzRJpV4jZ50ll7h74koTVlYGBe/EBz4y02+JF+0WX2eA+K2WN
	 wDlBGPh1gEf+AaaW5oxHUGhYVXtg2sIV2AMRpUmPnWJb8hYyhPeKajf3oSje1zUHZSw35
	 0izCNs5mQNqXI+npdceHIRvk3OsMf/BkDvlpoU7vATKoHiARWkpnXFPEFIzt1uZ5C9oq3
	 Sp5zLScVatcfaiAyTX3PQpb/kPJzC6PaJv4zL/aJdjkrFh/UE5aaAEUOHkNpir3YfyM3V
	 DTPt7vp5ZsLsV256XPnDJMKYyyK8gnydchIDbKvKwq7zE9DnFQ+aDBqp8JNsy5F0OoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=R6ssUCk0;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8ACA606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 22:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8ACA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=R6ssUCk0
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91c1f548f87so17899116d6.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 14:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1796424877; x=1797029677; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/GFTgTACE4qvKF4sWjOGt2V2zv1B9GJqd0es8LrULY=;
        b=R6ssUCk0UhQi0nfMtYlDdzTcvhf5qi7Ls7NLaELul9xmqeOTyO5Fe4GP6zTt4AZBF0
         1hACFLA3bhUDnBhAJMCcGA9xRhaq+SPmGRwW4H//15rCARxoqhhAjO3NhX4f7kA589wr
         kBsXpadgHR1Tc3ZgSCo67msYuiZQMDNEIt8+k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424877; x=1797029677;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/GFTgTACE4qvKF4sWjOGt2V2zv1B9GJqd0es8LrULY=;
        b=0cn+S06SnjhujvKzD8X00qf8Wz21kJOByRiG8IJjOSV+1CPq6DfHgM527iXp0yIfnz
         tl+ZRhdE0SzMccsHL4LX6Nu7LvtOqULmbUyHuTCBMkQY7okA+xbUygUnwwF1u3X5OLBh
         ud2fJrzXTprBzxLxqK+XymnTDbvadzCVQVy+pgS6a0KQag4Jc1u1u6km2XFyRw8jIZPF
         DK1gy8KdlxTVe2vTaEBVoxWCrnVW+NPAI49/AIoLXH04uorOA3ODombIVatRIwTZu0tw
         brEiO0mKEprQIaiHSmfnlb5KoCSg8rBO8KcvaXh6AEBJlyswpTlWlnFJt7J8INZD1aw/
         toRQ==
X-Forwarded-Encrypted: i=1; AL+hErF2X8tnBPTyTaSZfK4ecpa9UGHEjdkxvRTGbXIrD9GIVl5xUocDW26zoZ2QM0ZLvoCPzBQl8yFrUJjl@vger.kernel.org
X-Gm-Message-State: AB4q+uH4j/FX5XOxj+/yZITzrGTJYfJ9OKp4g4sbSMJGRoQrPIbOzNVx
	ppj305IP2DqC1FXbCKLOxU3+G6jrx1yA4zOEk1u5shH0DH41gij1WGlVmyUaqk4h8Q==
X-Gm-Gg: AZFdTZf8lW1/zKX55LxFAF5/V5Tztm1/nOwjpEOpApvBHIu29Znz5pbl7dx1FGZYpYF
	jJPByOnhUlgwBD6dTqKBk6y1XBmCVLwUigx5I6/KrOBeHnqEnICkMWh7dV7xagX7/ChjXyAnw5a
	9vy2Lrfx0a5o/wBCUVVrwtv9hoJESDU+JyXwejqG2BZFAdeklzRPpM9PioGN01ydav04mG1IUBg
	Fk5lwYuORRx9P0muTvoyBwGxdDToTLNWt9DhAV26fO4CZCQXSgyEEY/pCYTaOgTlIDZPN8bnXAH
	sJtP0CzmL1dMYCrO6pEwN3YErhmeZow+vgnXZyeew0h/Ae//VZCgSizjF4LbSF2xIo5un25mXEU
	tDsF/oo3K67oT+TaI/QLO2nvj3MJP59IxENcvhelVqtVxO1l5mwlylBEnAfE5qQy1ex/AAMhTC4
	DL4Hch5tx7tXaJ4IWdvVx3LUNBHSyaFvEbYNgT8GLNxRHAOy2V6JhyI8k3dCWVI1A/zYSLi/2QG
	02n7c93U6FCvx1U3OVuhT4HUHQw3Usa4/7Jv4KKRnInHNDjQ/Gq7NB0YjX2gXt/5/Dd0j5x1nJp
	P8tVg0vWinmYjS9jWx8wlrCJFBg=
X-Received: by 2002:a05:6214:f22:b0:921:2245:73c2 with SMTP id 6a1803df08f44-921e267e9cfmr55970596d6.20.1796424876847;
        Fri, 04 Dec 2026 14:54:36 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id 6a1803df08f44-921e8d35af6sm17869196d6.16.2026.12.04.14.54.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 14:54:36 -0800 (PST)
Message-ID: <6bb44016-c84c-473f-89db-ff296241a0b3@ieee.org>
Date: Fri, 4 Dec 2026 16:54:34 -0600
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 2/3] net: ipa: add IPA v4.1 register definitions
To: robertijtsma@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alex Elder <elder@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261125-qcom-ipa-sc8180x-v1-0-48a889acbe6b@gmail.com>
 <20261125-qcom-ipa-sc8180x-v1-2-48a889acbe6b@gmail.com>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <20261125-qcom-ipa-sc8180x-v1-2-48a889acbe6b@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 5:01 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the IPA v4.1 register table (ipa_regs_v4_1) and map IPA_VERSION_4_1
> to gsi_regs_v4_0 so SC8180X IPA v4.1 hardware can be driven by the
> Qualcomm IPA driver.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Sashiko did a really nice job doing comparisons and asking
about certain differences.  I haven't looked very closely
at what it asks about/comments on, but they seem like the
kind of thing I'd want to know.

I don't have access to the Qualcomm documentation that
would allow me to verify that you got all the right
register offsets and bit positions and field widths.

But of course you can find your way through these downstream:
     drivers/platform/msm/ipa/ipa_v3/ipahal/ipahal_reg.c
     drivers/platform/msm/ipa/ipa_v3/ipahal/ipahal_reg_i.h
I don't verify all your bit positions and field widths, but
I have confirmed all the register offsets you use and they
match the downstream code.

It would be very helpful if you would refer in your patches,
somewhere (maybe in the cover page?) the downstream source
code you used as a basis for what you do here.

Overall this looks good, but there are a few formatting
issues I point out.

> ---
>   drivers/net/ipa/Makefile           |   2 +-
>   drivers/net/ipa/gsi_reg.c          |   1 +
>   drivers/net/ipa/ipa_reg.c          |   2 +
>   drivers/net/ipa/ipa_reg.h          |   1 +
>   drivers/net/ipa/reg/ipa_reg-v4.1.c | 475 +++++++++++++++++++++++++++++++++++++
>   5 files changed, 480 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ipa/Makefile b/drivers/net/ipa/Makefile
> index e148ec3..2420af0 100644
> --- a/drivers/net/ipa/Makefile
> +++ b/drivers/net/ipa/Makefile
> @@ -2,7 +2,7 @@
>   #
>   # Makefile for the Qualcomm IPA driver.
>   
> -IPA_REG_VERSIONS	:=	3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.5
> +IPA_REG_VERSIONS	:=	3.1 3.5.1 4.1 4.2 4.5 4.7 4.9 4.11 5.0 5.5
>   
>   # Some IPA versions can reuse another set of GSI register definitions.
>   GSI_REG_VERSIONS	:=	3.1 3.5.1 4.0 4.5 4.9 4.11 5.0
> diff --git a/drivers/net/ipa/gsi_reg.c b/drivers/net/ipa/gsi_reg.c
> index e13cf83..bad9fc8 100644
> --- a/drivers/net/ipa/gsi_reg.c
> +++ b/drivers/net/ipa/gsi_reg.c
> @@ -96,6 +96,7 @@ static const struct regs *gsi_regs(struct gsi *gsi)
>   	case IPA_VERSION_3_5_1:
>   		return &gsi_regs_v3_5_1;
>   
> +	case IPA_VERSION_4_1:
>   	case IPA_VERSION_4_2:
>   		return &gsi_regs_v4_0;

It's nice that the GSI registers are the same.

>   
> diff --git a/drivers/net/ipa/ipa_reg.c b/drivers/net/ipa/ipa_reg.c
> index 30bd69f..06dffc0 100644
> --- a/drivers/net/ipa/ipa_reg.c
> +++ b/drivers/net/ipa/ipa_reg.c
> @@ -114,6 +114,8 @@ static const struct regs *ipa_regs(enum ipa_version version)
>   		return &ipa_regs_v3_1;
>   	case IPA_VERSION_3_5_1:
>   		return &ipa_regs_v3_5_1;
> +	case IPA_VERSION_4_1:
> +		return &ipa_regs_v4_1;
>   	case IPA_VERSION_4_2:
>   		return &ipa_regs_v4_2;
>   	case IPA_VERSION_4_5:
> diff --git a/drivers/net/ipa/ipa_reg.h b/drivers/net/ipa/ipa_reg.h
> index 61b7c44..8bf908e 100644
> --- a/drivers/net/ipa/ipa_reg.h
> +++ b/drivers/net/ipa/ipa_reg.h
> @@ -631,6 +631,7 @@ enum ipa_reg_ipa_irq_uc_field_id {
>   
>   extern const struct regs ipa_regs_v3_1;
>   extern const struct regs ipa_regs_v3_5_1;
> +extern const struct regs ipa_regs_v4_1;
>   extern const struct regs ipa_regs_v4_2;
>   extern const struct regs ipa_regs_v4_5;
>   extern const struct regs ipa_regs_v4_7;
> diff --git a/drivers/net/ipa/reg/ipa_reg-v4.1.c b/drivers/net/ipa/reg/ipa_reg-v4.1.c
> new file mode 100644
> index 0000000..75f47b2
> --- /dev/null
> +++ b/drivers/net/ipa/reg/ipa_reg-v4.1.c
> @@ -0,0 +1,475 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +/* Copyright (C) 2022 Linaro Ltd. */

You should probably update at least the date on this copyright.

> +#include <linux/array_size.h>
> +#include <linux/bits.h>
> +#include <linux/types.h>
> +
> +#include "../ipa_reg.h"
> +#include "../ipa_version.h"
> +

In the downstream code, if a version of IPA does not define
entries in an array (such as in the ipahal_reg_objs[][] array),
the definitions should use the ones for the immediately *lower*
version number.  So for IPA_4_1, the values in IPA_4_0 should
be used.  (I think you know this, but I'm stating it for the
benefit of anyone who doesn't know.)

> +static const u32 reg_comp_cfg_fmask[] = {
. . .

All the same as IPA v4.2 here.

> +
> +REG_FIELDS(QSB_MAX_READS, qsb_max_reads, 0x00000078);
> +

I'm pretty sure IPA v4.2 is the only one that defines the
FILT_ROUT_HASH_EN register.

> +static const u32 reg_filt_rout_hash_flush_fmask[] = {
> +	[IPV6_ROUTER_HASH]				= BIT(0),
> +						/* Bits 1-3 reserved */
> +	[IPV6_FILTER_HASH]				= BIT(4),
> +						/* Bits 5-7 reserved */
> +	[IPV4_ROUTER_HASH]				= BIT(8),
> +						/* Bits 9-11 reserved */
> +	[IPV4_FILTER_HASH]				= BIT(12),
> +						/* Bits 13-31 reserved */
> +};
> +
> +REG_FIELDS(FILT_ROUT_HASH_FLUSH, filt_rout_hash_flush, 0x000014c);
> +

. . .

> +static const u32 reg_flavor_0_fmask[] = {
> +	[MAX_PIPES]					= GENMASK(3, 0),
> +						/* Bits 4-7 reserved */
> +	[MAX_CONS_PIPES]				= GENMASK(12, 8),
> +						/* Bits 13-15 reserved */
> +	[MAX_PROD_PIPES]				= GENMASK(20, 16),
> +						/* Bits 21-23 reserved */
> +	[PROD_LOWEST]					= GENMASK(27, 24),
> +						/* Bits 28-31 reserved */
> +};
> +
> +REG_FIELDS(FLAVOR_0, flavor_0, 0x00000210);

Are you sure IPA v4.1 has this register?  I don't see it in
the downstream code, and I can't check the documentation.
(If you read it and it reports sensible values, I'd trust
that it's there.)

> +
> +static const u32 reg_idle_indication_cfg_fmask[] = {
> +	[ENTER_IDLE_DEBOUNCE_THRESH]			= GENMASK(15, 0),
> +	[CONST_NON_IDLE_ENABLE]				= BIT(16),
> +						/* Bits 17-31 reserved */
> +};
> +
> +REG_FIELDS(IDLE_INDICATION_CFG, idle_indication_cfg, 0x00000220);

I concur, 0x220 for the IDLE_INDICATION_CFG register is
correct for IPA v4.1, while 0x240 is correct for IPA v4.2.

. . .

> +static const u32 reg_endp_init_hol_block_en_fmask[] = {
> +	[HOL_BLOCK_EN]					= BIT(0),
> +						/* Bits 1-31 reserved */
> +};
> +
> +REG_STRIDE_FIELDS(ENDP_INIT_HOL_BLOCK_EN, endp_init_hol_block_en,
> +		  0x0000082c, 0x0070);
> +
> +static const u32 reg_endp_init_hol_block_timer_fmask[] = {
> +	[TIMER_BASE_VALUE] = GENMASK(31, 0),

Please align "= GENMASK..." the above with all the others.
IPA v3.5.1 included this comment too, which might be appropriate:
/* Entire register is a tick count */


> +};
> +
> +REG_STRIDE_FIELDS(ENDP_INIT_HOL_BLOCK_TIMER, endp_init_hol_block_timer,
> +		  0x00000830, 0x0070);
> +
> +static const u32 reg_endp_init_deaggr_fmask[] = {
> +	[DEAGGR_HDR_LEN]				= GENMASK(5, 0),
> +	[SYSPIPE_ERR_DETECTION]				= BIT(6),
> +	[PACKET_OFFSET_VALID]				= BIT(7),
> +	[PACKET_OFFSET_LOCATION]			= GENMASK(13, 8),
> +	[IGNORE_MIN_PKT_ERR]				= BIT(14),
> +						/* Bit 15 reserved */
> +	[MAX_PACKET_LEN]				= GENMASK(31, 16),
> +};
> +
> +REG_STRIDE_FIELDS(ENDP_INIT_DEAGGR, endp_init_deaggr, 0x00000834, 0x0070);
> +
> +static const u32 reg_endp_init_rsrc_grp_fmask[] = {
> +	[ENDP_RSRC_GRP] = GENMASK(1, 0),

Please align "= GENMASK..." the above with all the others.
Also add this, as is done in *all* other definitions:
			/* Bits 1-31 reserved */

> +};
> +
> +REG_STRIDE_FIELDS(ENDP_INIT_RSRC_GRP, endp_init_rsrc_grp, 0x00000838, 0x0070);
> +
> +static const u32 reg_endp_init_seq_fmask[] = {
> +	[SEQ_TYPE]					= GENMASK(7, 0),
> +	[SEQ_REP_TYPE]					= GENMASK(15, 8),
> +						/* Bits 16-31 reserved */
> +};
> +
> +REG_STRIDE_FIELDS(ENDP_INIT_SEQ, endp_init_seq, 0x0000083c, 0x0070);

. . .

> +
> +static const struct reg *reg_array[] = {
> +	[ENDP_INIT_CTRL] = &reg_endp_init_ctrl,
> +	[ENDP_FILTER_ROUTER_HSH_CFG] = &reg_endp_filter_router_hsh_cfg,
> +	[COMP_CFG]			= &reg_comp_cfg,
> +	[CLKON_CFG]			= &reg_clkon_cfg,
> +	[ROUTE]				= &reg_route,
> +	[SHARED_MEM_SIZE]		= &reg_shared_mem_size,
> +	[QSB_MAX_WRITES]		= &reg_qsb_max_writes,
> +	[QSB_MAX_READS]			= &reg_qsb_max_reads,
> +

Why a blank line here?

					-Alex

> +	[FILT_ROUT_HASH_FLUSH]		= &reg_filt_rout_hash_flush,
> +	[STATE_AGGR_ACTIVE]		= &reg_state_aggr_active,
> +	[IPA_BCR]			= &reg_ipa_bcr,
> +	[LOCAL_PKT_PROC_CNTXT]		= &reg_local_pkt_proc_cntxt,
> +	[AGGR_FORCE_CLOSE]		= &reg_aggr_force_close,
> +	[COUNTER_CFG]			= &reg_counter_cfg,
> +	[IPA_TX_CFG]			= &reg_ipa_tx_cfg,
> +	[FLAVOR_0]			= &reg_flavor_0,
> +	[IDLE_INDICATION_CFG]		= &reg_idle_indication_cfg,
> +	[SRC_RSRC_GRP_01_RSRC_TYPE]	= &reg_src_rsrc_grp_01_rsrc_type,
> +	[SRC_RSRC_GRP_23_RSRC_TYPE]	= &reg_src_rsrc_grp_23_rsrc_type,
> +	[DST_RSRC_GRP_01_RSRC_TYPE]	= &reg_dst_rsrc_grp_01_rsrc_type,
> +	[DST_RSRC_GRP_23_RSRC_TYPE]	= &reg_dst_rsrc_grp_23_rsrc_type,
> +	[ENDP_INIT_CFG]			= &reg_endp_init_cfg,
> +	[ENDP_INIT_NAT]			= &reg_endp_init_nat,
> +	[ENDP_INIT_HDR]			= &reg_endp_init_hdr,
> +	[ENDP_INIT_HDR_EXT]		= &reg_endp_init_hdr_ext,
> +	[ENDP_INIT_HDR_METADATA_MASK]	= &reg_endp_init_hdr_metadata_mask,
> +	[ENDP_INIT_MODE]		= &reg_endp_init_mode,
> +	[ENDP_INIT_AGGR]		= &reg_endp_init_aggr,
> +	[ENDP_INIT_HOL_BLOCK_EN]	= &reg_endp_init_hol_block_en,
> +	[ENDP_INIT_HOL_BLOCK_TIMER]	= &reg_endp_init_hol_block_timer,
> +	[ENDP_INIT_DEAGGR]		= &reg_endp_init_deaggr,
> +	[ENDP_INIT_RSRC_GRP]		= &reg_endp_init_rsrc_grp,
> +	[ENDP_INIT_SEQ]			= &reg_endp_init_seq,
> +	[ENDP_STATUS]			= &reg_endp_status,
> +	[IPA_IRQ_STTS]			= &reg_ipa_irq_stts,
> +	[IPA_IRQ_EN]			= &reg_ipa_irq_en,
> +	[IPA_IRQ_CLR]			= &reg_ipa_irq_clr,
> +	[IPA_IRQ_UC]			= &reg_ipa_irq_uc,
> +	[IRQ_SUSPEND_INFO]		= &reg_irq_suspend_info,
> +	[IRQ_SUSPEND_EN]		= &reg_irq_suspend_en,
> +	[IRQ_SUSPEND_CLR]		= &reg_irq_suspend_clr,
> +};
> +
> +const struct regs ipa_regs_v4_1 = {
> +	.reg_count	= ARRAY_SIZE(reg_array),
> +	.reg		= reg_array,
> +};
> 

