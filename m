Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455085;
	b=qEeAzevKoJuDldu3WuWXUCXX8SSCFraq93IXe83RpVoXI6adLK8ZmIGggoP/WWmVI76L
	 /iCBc26kJ1cMUnIYVvG2Q3hND9SA3rgTr3c7Gq5DFRZL+JFp6wBzE5Uk490mAR+fiIflg
	 dCWhmJ7QxxVLLOVBTgZ/qSKaG/5jj+3aInB3vBIJP+rsBlyVuzRYUZh/m2Iyk0gnDE5oe
	 R74lD6JHmP4eEEOqKDVSfEJO+XlI7Xmo2Uos3XuckUYv1IYnhNfO0+9Ov+GV8sFbkA9+h
	 kptqxTZyz/qR3dS5U+60X5K2CBgyLeOyIk3OR7X5VN0zFVpgS9COhLy9Qxyr/vPFH4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=X1Kkfa7GxaXKWYwOI3VtzZ2F8tUsaq0eO1yzXbAcfbE=;
	b=bCplF7OCSPZ6kUaUUIhEPE/u3soQcyv8byQLkGc9uoyO8+kIZeNcpN5ZANQVBWEHjFeF
	 VCQdV1srXUnxNUe9q641Lj+Vdg5gEwOMoup+gcwWZHuakBOw7EmglWKNN4jXmCF4xj4o4
	 eE+uY0drfpIF/W2608cO2p/OUPTm013xcCACjC+7HUtrAHtMuWr1TQm8Pzs/mTFcfmn7d
	 7OyEwlZx4QMljl1WbdhXV3RdpjoZmvrCMAf8CR/3bM6B9ILlcmuk8zytd8Q5L8SAJ4bbv
	 Yk0YyQ7peM+lj+HMylteRqLvq3Jb5G7+jfn/jCALA3WjQ/tk9yO4/zJFVNvrcXglqHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=solkMfA9;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCA6606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFCA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=solkMfA9
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd84544573so35022135e9.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 02:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798455083; x=1799059883; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1Kkfa7GxaXKWYwOI3VtzZ2F8tUsaq0eO1yzXbAcfbE=;
        b=solkMfA96PS1kpHOG4zjpOq1glp2yHUz3uVDhDqaNWRYafnY/n5RYYEitWF/rmODq3
         hYj5hsW1wUAV3j0DFMOMXwNfgJyYOKYvOstZInrdbf9WW7fEhYqzpn5aaegZZ6dl2pyh
         595EcSFF5OJaLdRtp8JZQE1fwvXpDPDHMZiIF/SeoEsNb5oDu72jpTiHzfxXnMnn4IWM
         eq3O32JjoC0G4v0puDKbQy3k76/bU5BOqlSsjvU9yftUMuPICfLioewQLNj4y6ULxhtI
         R+izzJLHROz6+t1KO8ZVWXYcULEH4bN4Zzxo9C7DMRjonksqP8H5bPGMRkO9cFlPGH4V
         UzFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455083; x=1799059883;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X1Kkfa7GxaXKWYwOI3VtzZ2F8tUsaq0eO1yzXbAcfbE=;
        b=TNkO+hBgTwy+SxVUAaAL08Jbc652ex21YHqDaGz1S/eT63WkGpVFHu/3v1gRotOp4P
         ALgnAGAjJQI4qTgKpc209Ch2Juacw3ae5T6KmMR7KyLOm+EeLn7YgXh4FaRIPV3Ih0c2
         k3ThcQE9pieExsN2MbC6NOwd0rFYCeuI13BFQPOBM16Jk2x95Hd39CRxFb+tJTNTMsY3
         TPmRehUVB2fR6qmQk39CV7WuLy7cSwYA4cSbGgKEberE/RUmXCBh8eNblS5+4pWV0aY0
         N6fKDdGMDvrWBfqX3d233g72I/eRO3X5TrNEtilAzyH//Tc1pLmFsL9QN60ue8/3bsx3
         /hpw==
X-Forwarded-Encrypted: i=1; AL+hErFKPxQYtQpj9CKQcN7EGNkSOaI4uT/jpuBivTifd1Nqv3ntQJBTE/RJ/rs3mfoRoP62UJeeRfBLlPRs@vger.kernel.org
X-Gm-Message-State: AB4q+uGflOmzxYkqDWn+Eg2nRX5Zkfk1OqS1wCyPmCjtxGr1pPsrpL6A
	i832hhwmwgNdhSmAIgMN9hU64CDXZ4w7vAwge3mxKCXU3NNVPtWl48rhKH/8F/j3uPLFoCU6iuW
	XVKhJxg0=
X-Gm-Gg: AZFdTZcv538vkietr0hbOHqNwZURHD7DpI03a1TitFaUkTC7X6Rz8ukpNaBP1/HqSRD
	VZkcc+2WBjmtakBcivFMGX8zRyX8xmR6KMoHnD8onXAIANTpJ1VNesHltRNnSM4jkZwGBejfMCQ
	+dUaLRc2HgrW3l6mGiFiFoDRnbNaExmfrekTB/E06En2ExBRIa9jANXJcx2gs5RO4N7+w7JvdUf
	ghFgnH44l43IHDZG8dVGymnZrNsN7Bmp5wPi182q44GA2aiKKWL6zfS2DrEO5w+H26PhSclCQ6k
	YNi5XcVDWbj9aG1A9bOR0zTkeHHkV8btA9ips+pXna2clMHfeYzsjT2rLsExcoTTe32am2jo5V3
	mXvHI6yG+6YtJW7xZGpGHBpgrvQGIMmB6/mNBiyDYsmaeR9GrImDhAOhx2oPdlyNv9C6CBPp5WE
	pfdca4eH53wogCBImHEgx103HlLnNQI0ICr2MJ9DUSVkqijzcRD4QMCvl/vyMFUGMlXTrzCf3Hr
	2l6WH3v7GBXlE2fmE0U8t74efjk3E57dDJlGMImk7qVZpFTHkVOaHzhZBd1HSJPLq06NXgcvGby
	HkO5urWBmbpkmAKQMn3hcyxJokebUfAQa5WZe1xj+gZwSaKtHBj4vo5REQuRB532KkC6bnd3vJn
	RhWXC
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr284838865e9.18.1798455083205;
        Mon, 28 Dec 2026 02:51:23 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm722133815e9.0.2026.12.28.02.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:51:22 -0800 (PST)
Date: Mon, 28 Dec 2026 11:51:18 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 2/9] pinctrl: qcom: spmi-mpp: Make direction changes
 exclusive
Message-ID: <azI_JgUpNsJhPkEb@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
 <20261228-spmi-mpp-fixes-v1-2-6892b3a73c69@linaro.org>
 <sashiko-outbox-290226@kernel.org>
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
In-Reply-To: <sashiko-outbox-290226@kernel.org>

On Mon, Dec 28, 2026 at 10:30:27AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] pinctrl: spmi-mpp: pmic_mpp_config_set() output-disable drives
>   OUTPUT
> - [Low] pinctrl: spmi-mpp: missing PIN_CONFIG_OUTPUT_ENABLE in
>   pmic_mpp_config_get()
> --
> 
> commit d67827d4c2615e021c9988ab0aa77801ebcd34ce
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> pinctrl: qcom: spmi-mpp: Make direction changes exclusive
> 
> This commit updates pmic_mpp_direction_input() and
> pmic_mpp_direction_output() to disable the opposite direction when
> switching GPIO direction, and adds PIN_CONFIG_OUTPUT_ENABLE handling to
> pmic_mpp_config_set().
> 
> > diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > index b429957c2ce99..e91fe10db9b31 100644
> > --- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > +++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > @@ -450,6 +450,9 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
> >  		case PIN_CONFIG_INPUT_ENABLE:
> >  			pad->input_enabled = arg ? true : false;
> >  			break;
> > +		case PIN_CONFIG_OUTPUT_ENABLE:
> > +			pad->output_enabled = arg ? true : false;
> > +			break;
> >  		case PIN_CONFIG_LEVEL:
> >  			pad->output_enabled = true;
> >  			pad->out_value = arg;
> 
> [Severity: Low]
> What happens if a pinconf caller passes PIN_CONFIG_OUTPUT_ENABLE with
> arg 0 (such as output-disable) when pad->input_enabled is false?
> 

This cannot really happen in practice because the DT bindings do not
allow it. It's only for internal use here.

> Because pmic_mpp_config_set() is the public pin_config_group_set
> callback, this now succeeds instead of returning -EINVAL and sets
> pad->output_enabled = false with pad->is_enabled = true.  In
> pmic_mpp_write_mode_ctl(), when both input_enabled and output_enabled
> are false, the else branch still programs PMIC_MPP_MODE_DIGITAL_OUTPUT
> (or PMIC_MPP_MODE_ANALOG_OUTPUT), so hardware actively drives the pin
> while pmic_mpp_config_dbg_show() reports it as an input.
> 
> Handling (!pad->input_enabled && !pad->output_enabled) in
> pmic_mpp_write_mode_ctl() or keeping the direction change in an internal
> helper would avoid exposing that mismatched state.
> 
> [Severity: Low]
> Should pmic_mpp_config_get() also handle PIN_CONFIG_OUTPUT_ENABLE to
> match pmic_mpp_config_set()?
> 
> Because pmic_mpp_pinconf_ops.is_generic is true, debugfs pinconf-groups
> queries PIN_CONFIG_OUTPUT_ENABLE through pin_config_group_get(), which
> falls through to -EINVAL and omits the output enabled state.  Matching
> the PIN_CONFIG_INPUT_ENABLE case in pmic_mpp_config_get() would keep
> get/set symmetric.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org?part=2

Anyway, I added the following fixup locally for v2 that should fix
those.

Thanks,
Stephan

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index 4611b95bdedf..ac30c0552f92 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -379,6 +379,11 @@ static int pmic_mpp_config_get(struct pinctrl_dev *pctldev,
 			return -EINVAL;
 		arg = 1;
 		break;
+	case PIN_CONFIG_OUTPUT_ENABLE:
+		if (!pad->output_enabled)
+			return -EINVAL;
+		arg = 1;
+		break;
 	case PIN_CONFIG_LEVEL:
 		arg = pad->out_value;
 		break;
@@ -494,6 +499,13 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
 		}
 	}
 
+	/*
+	 * Neither direction would be enabled, which the mode encoder turns
+	 * into digital output. Reject it before any register is written.
+	 */
+	if (!pad->input_enabled && !pad->output_enabled)
+		return -EINVAL;
+
 	val = pad->power_source << PMIC_MPP_REG_VIN_SHIFT;
 
 	ret = pmic_mpp_write(state, pad, PMIC_MPP_REG_DIG_VIN_CTL, val);
