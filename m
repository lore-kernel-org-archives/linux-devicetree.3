Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798277709;
	b=cwC2sRJ8Wbk3kzB7ZmTtt7RedzY7wfmSOA9Fvokfn2nv57r4pv/mVFIH5ZRUNi1qA+pQ
	 RoEyvn3EZsoBurpsh05P8EHq+uzSbrZ9/JmpVgJAr2M3K6/xWx6DTZ0DlQgXzgGO/61OX
	 H5saJagekxXkrLdT9A9NUGWzJ5gS49ryaBgrmtVPe+2qNSYnkkd68WCtnWD+holuV4ydK
	 GFD5m2niPHSknOwmv6jZjCKUix3OWgDwmpB2g0cy2ZwspEZ6o0yWOrKN0iYzEQu/lb0OJ
	 Dq+SWWK7WHA86T4C0P626Ja9KMDAHnzwN04QjsBnQbLImGsBxgRin9wQQ6dHPhueW9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798277709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wVLLYMo7N9IaM8V7Axhh8DrZLVL5HU9jO39OUrkFHFY=;
	b=jcHO72pLbD9/dT+mf28qfLJGmmvOkmsN7xBfGHe2JNhUHn5QILvS0NveE7OVf8MpTdTf
	 zNLFc00DRG/Od4B1fryl8iSIbnpTKf9kT3LV5itsHPy2rmVFhCAT+0fv4Mffa4UDpybh/
	 a93ruNKEgT6Uz5yumV4jihHH/BFXds25BlnDDW2/rYr9ZypW3m0IxU0m0XIdr7GEDOk0R
	 WeWVFqpN+smltQTu+RCeuUnqlgHIgigBF06spbviMVbXemJrtpXLzzSC8oCmb+DKfJNc9
	 TjJuuA5Dtv9aqFPUz82U0I8O5FfBPccGwoYWQ3lqJuCHz6nivRRELAwSPR8gVFmJZ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g004+WcS;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9F3606A326
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 09:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E9F3606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g004+WcS
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso4482150a12.2
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 01:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1798277706; x=1798882506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wVLLYMo7N9IaM8V7Axhh8DrZLVL5HU9jO39OUrkFHFY=;
        b=g004+WcSeaYfHrHNvWnuFB3lXIdQhHhFVzVOc1srlTzbBH2Zb4RFuPfjCfIleXXoOu
         VJZltjaX0W6GdqhymL14l5HMXkSG+VpsukmFtxP64s/oGFA8fMb+yRhk7JQEnlF6jCwo
         5mHsdej4kv38JheRu8+DKWtkUfSLGDI4Uf0U5XsRSD4nlQok7o+U+vr/c12JaveSxEDQ
         XeLqeP8su0TKdEQqFPCKdOH1Ka4D9SlzPQw1yNI093GAEzyV/c+Oynh4zBRp12mkgY9q
         EkRwElV+Ou90+QGed5BBv+3yj2rO/9hi7iFWxTI7HAMT2LdLYBonH4FMRRAnSn1/O/in
         xmgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798277706; x=1798882506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wVLLYMo7N9IaM8V7Axhh8DrZLVL5HU9jO39OUrkFHFY=;
        b=OW/bSCWo9TWGLw9Rrg9HhdHODuOl26HHdO3cnBqhLr1k7O38Vx2H0uBV3+fLcfMwpv
         xf2a0o2dR7Id2M+oWRfdNoTIdzUN83riGG56Hk0OOYEcTthDd2Mw5vbYLwu+tYJhAftp
         w5cUcH1CXNkrK4Z4yiD7l/t0/SW8hGH6yge8bskJxT6J57deBrun5L8KJNqC4mf7Yh0Q
         mx5JiBD79/ZmZH4Rwpppzz3I3X27YYqFKBa4mklUlfS5WAr0cy03FgR01gT+uS8b4l3t
         853i+pw2GdsJILJ/EM7PlWfSEv5cib7wVTBmw7f2bzlbNGV+rgXH1HYQxHS08l3+Jfy0
         LqDQ==
X-Forwarded-Encrypted: i=1; AL+hErGYs7H6p74DUdNx9ufU9WSRX/CEZyIIhJttxxS/jUYJ8mM6QWYGnCkaxNdSZ16HuqkwdP9BeYdAZdaD@vger.kernel.org
X-Gm-Message-State: AB4q+uH0V4wu0WghTr+1WjbPzj//FHm/S/pdSPPLhV/27tks9V8IIy8T
	+K1S6J4yFJcwvmY8vc1K7BF6ChAdG1I4pmlZXzJrOG8BxomkGgWc8hefaZrzmunHEfw=
X-Gm-Gg: AZFdTZc/NmdmItXKa5lO/5LoJ28dxSPEus84USFIzrQ6nwQ3RoBoTCdMS3CqbLz1xde
	RUz7qz+PxOfHnoGL2LvSRMNGw64b/s8JoiKsKYvcdL8hTB7dWv5z26hzGhtZGjpLvvYNDncN3Et
	RlDYOH9CTp+vSh/hAPCOk+td3D5fKRU8zX09O+S+JemzoXFau7MpIpjY1seMoWtD521cvIzffRm
	xW1puGGFHv/4Kk5hO3us/ByQCYz2Dw1Yng2vaeQlYS1Jw14I3cbELQthTvFlOl8D9AM7AAu4pkm
	5nRj6+Yjk5PZFq/cSrShxrS1UFIobrtg3X0T/fgFwlk1DS7BPQWG+oY3vbZLnTKl3NWdD3ahJ3S
	OEypfoiPOVbp74jXfyqcacuogLNCWE816QiMtC0qyXLDMFKKGzqEDYIxYTNOPJg3SVdb/ORjhOE
	FPSn5h+A67OJcWgbNM0AF6ItO/Lm305aNpFLd675HyUu0HR/wfL31SiHrTMdEH3NOWSzyaC00my
	lCksNW/Hak1wkcaIk+Xm7YsRmfeeLUcyrvrd8RSHiShNub9N45LfKjx4f3NfKs7WRPxPFzS1jTe
	cRUaNn2ib4263IqBVbuqRZrOj5GvQl43adkwwn7dZDWmzg==
X-Received: by 2002:a05:6402:2b91:b0:6d1:8dc1:740d with SMTP id 4fb4d7f45d1cf-6d2ff7d41eemr6511201a12.18.1798277706175;
        Sat, 26 Dec 2026 01:35:06 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d0b9893065sm5050568a12.34.2026.12.26.01.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:35:05 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: amitk@kernel.org,
	thara.gopinath@gmail.com,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	abelvesa@kernel.org,
	majidhhdri@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] dt-bindings: thermal: qcom-tsens: add qcom,sm6125-tsens
Date: Sat, 26 Dec 2026 12:34:58 +0300
Message-ID: <20261226093459.3957913-2-admin@mswin.me>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226093459.3957913-1-admin@mswin.me>
References: <20261226093459.3957913-1-admin@mswin.me>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

SM6125 has a TSENS v2 block with 16 sensors. Its register and interrupt
layout is identical to SM6115's, and it needs no calibration cells
because v2 self-calibrates, so it is generic apart from the SoC-specific
compatible.

Document it in the v2 list, bound by the qcom,tsens-v2 fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Roman Linev <admin@mswin.me>
---
v3: Rebased the same compatible addition. No change since v1.

An OpenAI coding assistant recovered the posted patch, rebased it
and ran the host checks.

 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index 3b440f395fe8..2436e51d7e20 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -81,6 +81,7 @@ properties:
               - qcom,sdm845-tsens
               - qcom,shikra-tsens
               - qcom,sm6115-tsens
+              - qcom,sm6125-tsens
               - qcom,sm6350-tsens
               - qcom,sm6375-tsens
               - qcom,sm8150-tsens
