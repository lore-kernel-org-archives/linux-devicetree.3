Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167832;
	b=JtpaFTusyi0U39drbiJZ13acVK+3MPR8gT2Ol1pcDH7jaQi9goGly1cLWJB+JJ8l+SNK
	 SMRn3TI7IgJ2gJ5JmAay44tZsOdhrG2PpPBDzrZGTDjfBjInauCfussgIrdT7cDgzt3zk
	 WkrmmOgmMYJGKKX0D4nSlYJq560hHOwdfOqLdRxHqZQLQods/8lydBKc0Y0CX2S8Nu5vq
	 n696FyCB4eYipl4TeQwsYP/iDGZGTMw26V1kF/KG40WeO/GmQc6Z2GOpXhn0aE8c9wGyL
	 2gw1uXD1G4RBx/QgsA4nwY5XIDUl+cYNENwChztlflQ1n028mrzqO87oa0jSqg+K1uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NJUvjps3dgmhY1EP39y7P7slBs4jF788z2ZA2hufw5I=;
	b=EnbgsTGeFcvVDc1YDGvkyj0Pry2gHGinCtJ5ypJ8M7EwHyEUDy3SuogS3O2MRrKRTsxa
	 tKqWPgcR5M4w2/zRpdKTx99kZVbaekvBgztHk0HVzhESPbeKXoduIew39IdTph2bIErzP
	 LwE+veBHVv5RJESfyj1ZxJCNpbDC5oSlPYNrWcS6wRafFUC35SCbZhEH76GvTrijmNT+Q
	 i+cfOPkCaVMEnV66T1SOiNW70UYUvirwZk0AUpYyz37aCY6umhtIcywaCecD9RcwMwKpC
	 SPwAwUvMIzLWehQq/rgb74vlbaUmbjtNfqkTjFfIG3V6A1ZOVn8WP855DK6lAb5266g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgALhuCs;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5932A606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 03:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5932A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgALhuCs
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab58f2d41so7481189eec.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 19:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167831; x=1798772631; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NJUvjps3dgmhY1EP39y7P7slBs4jF788z2ZA2hufw5I=;
        b=zgALhuCs/D887gf2vPSELvXMdjuAZ97LzRV3A8dxfCWn9BzrY0DHOVazY4vtG8260O
         EKYEwiao/mZNSImvv/Lh16UqSmcZbHD8A/YFYZ+g3Jf8L7XVC3AOPq/GuGMhN4LLRrJ0
         GLBsQY0r0kkIrWKCm1BIcG5KY2PwFk2CSScshz92pZR+cEsG4ch0wKb7Rxsh2uA/lbfZ
         oD12ge9PeV32a246X/tMrRqk6pNfqxb+TwyX+3QwcDEpmZQmu4/7D/o4KPMKNMP16o2N
         93ggMP+BMYvyHK0Mm4q4835yM/Y+zMIQTsr2FY/Ytzdp5hsOUiuglPQzdzlAMKDnAtGY
         VlsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167831; x=1798772631;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJUvjps3dgmhY1EP39y7P7slBs4jF788z2ZA2hufw5I=;
        b=kMjYRDvKbNNav2NE31FPT37SBPrAC/4pKYxoQ7nihSDbqN8ufJn6UJKe731iP0wUOf
         Cy0hLKtB/GKla2zLGgP60l3HLQTwf3svxrXP0RwZKqQlY9VhoQnQi1A3uFjt2KtFIyco
         44Aa2ST93TgFaVmlT/fKKi1SCWrBG7gWgXvYLntVsXvU/pCeVpbRV9GhT0pRrM+hM618
         L+NV4nwWv4rB/CQ3tKfatXEHEqtiXavG9X+7MdbqEQ23g+2A2MatbcQ8t/pf9SQuGuq4
         2er/g6aUDpsjFCsF5bCLQwLSzwaVacPPuGooTpLiNEqQF6HfA4/FeNEW212OMDEJVH4q
         qMdw==
X-Forwarded-Encrypted: i=1; AL+hErF7+rm8ZysW/5FY+O5h/sLWtJKGuK5bq6ngCyceEZVOazkcsu+rmcRvH4eSaaeUA6j1G5aCg2q/+TO0@vger.kernel.org
X-Gm-Message-State: AB4q+uHD5qly7NqG78oElb7R61SqT1vmK/Zra7GNO9QWar4wP6OroR7/
	jTznQ39BJvLeIekDF01WUSLJhzWGbHiuHqtk7MmGmevmLQx0w8LXMzai
X-Gm-Gg: AZFdTZc4d+Z/9oP4toKT26TlNb6mscxAq1GdjFBpnFEsQX1xswm7R39+xcs5gSr5Wxw
	4wY/oT4vwxJbn8pHYYMbs9EM74U9Qh6ZrmOYgpqpwetNUueJYe+Y36SD3lcYhDGGOVXWLU6/fAs
	njwe8ke4zdq8VZvzN3gBBba1Sz9jLhHMGn/AZv3yUMGTv4F6Eu+8PPjhgVL+p85/awvFSeIui2f
	3LrfTJ9IEeBcv6WD+xb4J41LVuHQIcmDAOwgepYUlck5/ADZ7oqMBpEYUFOYpb9BNwCI8oWquk+
	7EwkmMfYvq+zeK0nptMaFUov+wTR5R79684c8rp36NZpocvBNQ8H8uWZ69yqbVtFemdWcYawkb5
	845np26r3vOLUdUxIwrdzbjyNexQ8F/6VMJJQl+Kg/4ImHtJLQupLuCoWH32ceSfSDivrwNtuVz
	kRTWesp300OHFznQafZOclUvpxo7u/viJoqBfKjZsnMNpr+Abswf7IdO17I+wBp3jaT4SxoMu/I
	7C8iAL+nfATJmQYLFPF3HvLCgzqzYgLtKkSdQruzA+QhGpBsj6H3sl4pgQrFCSb1Hpbx4MOrEPz
	6vDCROR9ZRLPfek2Uy5Zixbj0lClW+DMIQ02Jq9QFpCXMVzWnGRjoWzbsratRKd+EicrfzVhIzx
	JvQS8mNi4RXEnfDA=
X-Received: by 2002:a05:7300:6ca8:b0:38a:7c33:acb0 with SMTP id 5a478bee46e88-38b27895efamr13393801eec.6.1798167831497;
        Thu, 24 Dec 2026 19:03:51 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm10085591eec.27.2026.12.24.19.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:03:51 -0800 (PST)
Date: Thu, 24 Dec 2026 19:03:48 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: emcp@enser.io
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	"Jason A. Donenfeld" <Jason@zx2c4.com>, Matthias Schiffer <matthias.schiffer@ew.tq-group.com>, 
	Vincent Huang <vincent.huang@tw.synaptics.com>, Abel Vesa <abelvesa@kernel.org>, 
	Casey Connolly <casey.connolly@linaro.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Roman Vivchar <rva333@protonmail.com>, linux-input@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] Input: synaptics-rmi4 - keep supplies on in
 suspend if wakeup is enabled
Message-ID: <ay3dDc5u_gYPtwvZ@google.com>
References: <20261224-b4-rmi4-wakeup-v2-0-a8e05f66d2ff@enser.io>
 <20261224-b4-rmi4-wakeup-v2-2-a8e05f66d2ff@enser.io>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224-b4-rmi4-wakeup-v2-2-a8e05f66d2ff@enser.io>

On Thu, Dec 24, 2026 at 03:22:24AM +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> rmi_i2c_suspend() arms the attention interrupt for wakeup through
> rmi_driver_suspend(..., true), and F01 selects its wakeup sleep mode,
> but the function then disables the vdd and vio supplies. An unpowered
> controller cannot report a touch, so the wakeup it has just armed can
> never come from the user.
> 
> On a OnePlus 6T (S3706B, falling-edge attention GPIO, vio from a
> GPIO-controlled fixed regulator) with the touchscreen marked as a
> wakeup source, cutting the supplies also raised one attention
> interrupt, and every s2idle ended after 3 to 4 seconds with nobody
> touching the phone.
> 
> Keep the supplies on in system suspend when the device may wake the
> system, as edt-ft5x06 does, and skip the matching re-enable and startup
> delay on resume. A device that may not wake is powered down as before.
> The cost is the controller's sleep current while suspended, which was
> not measured.
> 
> Loic Poulain posted the same suspend and resume change in 2021 [1],
> together with an unconditional device_init_wakeup(); it was not
> applied. Here wakeup capability still comes from the "wakeup-source"
> property.
> 
> [1] https://lore.kernel.org/all/1637085699-1914-1-git-send-email-loic.poulain@linaro.org/
> 
> Fixes: 946c8432aab0 ("Input: synaptics-rmi4 - support regulator supplies")
> Signed-off-by: Erik Peterson <emcp@enser.io>

Applied, thank you.

-- 
Dmitry
