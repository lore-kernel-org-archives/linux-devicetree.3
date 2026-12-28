Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471422;
	b=OnuaiEjcyzpaBR/bc4x4lsJrmyxFFSCw9CaQqQiw3EQdHCTmlveYlH/gJ9tDtnjm3fQN
	 Cldlpz0EDACTlnfkwI4nbbWuJhYz7py8ViFpMQ8kFoHT/wVIfcnZtQMy7SpSZSPEobM3L
	 fOVvvH/tpke+pNOi/28bidf+GrkoCu3eKFEr3lylBjS9bmIE8NpFhkRWTsVadHGGrilcW
	 xn5BOeUH2xtGg9tMh2hqm4hJmt7mih54G3rD820seyrTpUBXbuagwzWBubfMhncZbSd4I
	 MheIGJng7Wc3ZwZw2KXCZQCTqLNmZtm+YQdTTwJBZPe8OA+M8QWbNKn/5lUiUvaj8zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=vnSgq3Z5h8C6SKMkMHIZKlpzYn3H9wf7l/+t5he+Q8Q=;
	b=dy2ZwyhFZF+7W4gmQoL2kB+pbZAtubdVUcWkbAzerbRI4ahoXzHXSIvGr2kDDazLW4W/
	 YWH0orVFl+5fPGZaYrxX5L2iTGR8F3FM4/BAS8Of6oSgrIig0Z3izLZisHlBy1R13I98/
	 jDmAyZtLblj6pzZXjGRrc6GO6gho994QdaABpwfKN+zmLUXsULACLzwlxKJvaLKQUW5VW
	 lkDUHTo418GlJBap2rTGnzWPiheuBESK10mIDkoi4n1rHusgJy6+359BfdnujZrrspzDb
	 MWUmnxOzBECwbRIkX2wGte8H2V850UBAR7Qden+5z0slNJAfj/+u5rX8vqWSU+Htt4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="waV1/DSF";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2878C606A684
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 15:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2878C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=waV1/DSF
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eff4679153so4586491f8f.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 07:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798471420; x=1799076220; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vnSgq3Z5h8C6SKMkMHIZKlpzYn3H9wf7l/+t5he+Q8Q=;
        b=waV1/DSF7AnF2oSQ/xs3Ur2vQkHcCCLhDk1WRYwTFyhwgz0eUq+JtrEg5fk3760M18
         Cggoo20qC6DjJiYHKIZt44t77AyJv05NtWFkcHIV6WI7OnSYqgN0fa5P2jfwIIbJAuA+
         xC3dFXH6XlV00qZukKecV17kT4XsRg5n/sZo5SEaD5EvxAA3NBvLvV85Qa7ziQ1BM2qf
         JxrykXAcCnm+3MUUofYMX8XJYRj2wNBkvqSHwKjvqreQyggbPRps3fW3C5mV4AB2nPSi
         BpEaVISbT78AvJAboflb1tivmt9Xz1s52y3Z0uTOp0cJNDE2icBS76crsw5xK4CSqBUf
         nf+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798471420; x=1799076220;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vnSgq3Z5h8C6SKMkMHIZKlpzYn3H9wf7l/+t5he+Q8Q=;
        b=HtRbLtPYRhsgG/4oKB0bloEYPWQMYbauKjdoc6uUTm20rmbnkJkEMqFkR04VnqO40F
         QacxgOenDPyZL2TPXtOavA12INPDdq6k54LRzKwlPAI1LxJR1smG2B1SoVOTbWji+NRQ
         6KCb6eJyHBfQtYSZz7KlGcBUth+LCHTbjET4JHJOkbneyGmUDfAEaW/ZONfs4qE3ySOt
         1OxSdxAs2vdkGDW+KZ7OeNQ1X9Bm0VqRvt2IopEmHCBMd3RV8EqcWLj76B7Um/I0oZBX
         +vC4N3dnlgLGYRmWnKHuj7KprM4zzh7175d6StK9QK8lEh0e7D3YuVcr4aowH+1RxvoC
         MkEw==
X-Forwarded-Encrypted: i=1; AL+hErFFz8+3wSPCt+ffD/Z7o4TVZvtqbXKtKjfg2L8eXJnUO/rJJGAnUE+wA6/QIDMiPdjDEMnUzW3VI/ju@vger.kernel.org
X-Gm-Message-State: AB4q+uFGLsj8mScXcD/GzKuZqkM/eIajamQ+3kU1d198RWWuj5bWSSsk
	1D/P7OX4Ssff4KNlFFwYU6jRZbfUwJkv9vrMWwnRFXOXIXwO6dO2yz3CuDnvckHc160=
X-Gm-Gg: AZFdTZcD3Z7ODKwL2/XabROSASV28pYwmAnEbagJB2oY7u57sBej0418224oQ7EjvOx
	FYmhFxjOLOGRwfLDby8b1soZWFIgNvsKgz0G6XEFSNMZ08smksCURcS+3xDBskfoIrRmbcvYA7u
	SrcvyloBs0NxfB4XtkxgrQNLW/K5OWRzMfs2+mYDXllHRJf/UTdmz2RfUe1RlA7uCy7d4lX+9f7
	oMn64a0cypECe88F+23aniQzDJDXaO6n62iKbtxQCAmpOx/JSGdThCBVyHphIycqi8TX/wI/Ps2
	3P/ZQap3kMJanCmumXawaW6EF++NGQIgdvHdtaYfKC95mXzJsAgelIPROShu2/0AYAVbxKBPPFM
	LVAHVjci2ugwNIrUjKTVQsv0d3Wo0P+vW7FvZ9XAf0F66EgMG+j8T2plIkSZjU/sJvu+FWWf4Nb
	ACZl+vUOiJlsIp/rYmOaP1IqerPCyB5wB86cvtgTiL90OcR8eSMtqFvnGKzFRk/AsXZWOQaiZp/
	SEHlxFdL67ZZs7cVcmuPx8ZYrfsESemeWyQsXG2PdBNoEKht5C+tnwbo4yTAxbkEv2QNfFO6+Ia
	78L+K8QBl3gR/7sgP+dz7OfQK+uIkMKl6IeND5GBeXVY2A0hr8meHe5f82o=
X-Received: by 2002:a05:6000:2284:b0:4ef:ec52:5206 with SMTP id ffacd0b85a97d-4f00dbffbbbmr34290493f8f.26.1798471420481;
        Mon, 28 Dec 2026 07:23:40 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm38961567f8f.51.2026.12.28.07.23.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:23:40 -0800 (PST)
Date: Mon, 28 Dec 2026 16:23:35 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 2/7] ASoC: qcom: qdsp6: q6afe: Add support for PCM ports
Message-ID: <azJ-9xxRmaFxjQW7@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
 <20261228-qdsp6-pcm-v1-2-27884c52e380@linaro.org>
 <sashiko-outbox-290562@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-290562@kernel.org>

On Mon, Dec 28, 2026 at 03:00:36PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ASoC: qcom: q6afe: order-4 allocation for struct
>   q6afe_dai_data
> --
> 
> commit 2b9cd95f841b67bd7e9cb6795ce2316044b34a6b
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> ASoC: qcom: qdsp6: q6afe: Add support for PCM ports
> 
> This commit adds Q6AFE port definitions, configuration handling, and clock
> IDs for the primary through senary PCM ports.
> 
> > diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
> > index 4d489db393565..76b101ecec6d3 100644
> > --- a/sound/soc/qcom/common.h
> > +++ b/sound/soc/qcom/common.h
> > @@ -7,7 +7,7 @@
> >  #include <dt-bindings/sound/qcom,q6afe.h>
> >  #include <sound/soc.h>
> >  
> > -#define LPASS_MAX_PORT			(AIF_TDM_TX_12 + 1)
> > +#define LPASS_MAX_PORT			(SENARY_PCM_TX + 1)
> >  
> >  struct qcom_snd_tdm_slot_cfg {
> >  	unsigned int tx_mask;
> 
> [ ... ]
> 
> > diff --git a/sound/soc/qcom/qdsp6/q6afe.h b/sound/soc/qcom/qdsp6/q6afe.h
> > index 1ac70eb628574..846bbbd1635b1 100644
> > --- a/sound/soc/qcom/qdsp6/q6afe.h
> > +++ b/sound/soc/qcom/qdsp6/q6afe.h
> 
> [ ... ]
> 
> > @@ -239,6 +252,7 @@ struct q6afe_port_config {
> >  	struct q6afe_hdmi_cfg hdmi;
> >  	struct q6afe_slim_cfg slim;
> >  	struct q6afe_i2s_cfg i2s_cfg;
> > +	struct q6afe_pcm_cfg pcm_cfg;
> >  	struct q6afe_tdm_cfg tdm;
> >  	struct q6afe_cdc_dma_cfg dma_cfg;
> >  	struct q6afe_usb_cfg usb_audio;
> 
> [Severity: Medium]
> Does expanding LPASS_MAX_PORT and struct q6afe_port_config push struct
> q6afe_dai_data over 32 KB into an order-4 allocation?
> 
> In sound/soc/qcom/qdsp6/q6afe-dai.c, q6afe_dai_dev_probe() allocates struct
> q6afe_dai_data (which embeds port_config[AFE_PORT_MAX]) via
> devm_kzalloc_obj().  Bumping LPASS_MAX_PORT from 205 to 217 and growing
> q6afe_port_config from 120 to 140 bytes pushes it from ~32 KB to ~38 KB.
> 
> On 4 KB-page kernels, kmalloc rounds that up to 64 KB (order 4), exceeding
> PAGE_ALLOC_COSTLY_ORDER.  This wastes ~26 KB and makes probe susceptible to
> compaction stalls or -ENOMEM under fragmentation, including during ADSP
> subsystem restart on memory-constrained platforms like MDM9607.
> 
> Converting struct q6afe_port_config to a union, matching union
> afe_port_config in q6afe.c, would shrink it to 44 bytes and reduce struct
> q6afe_dai_data to ~18 KB since each DAI ID uses only one protocol config.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org?part=2

This is the same comment as in my other patch, the fix is submitted in
https://lore.kernel.org/r/20261228-b4-q6afe-port-config-union-v1-1-08e126e4103b@linaro.org/

Thanks,
Stephan
