Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346789;
	b=rpJPsD89pbAVIXlx9YMCRQGjtUX58bvIOzGuWg7KXK+knjeMQjMmCZ4xV4K/q6T7IAb/
	 EAAnu2e4LggnxemkU1X2QcR90No7hcOfI/Av9yluo+q0vm8GIzaN9nCkqRwHL8YcQUgIP
	 blY+lhl7Hn2I/MAMRUiQBm+lMZ7M0eBtUfbuN2j2fwka1t94C5G1eJbCanlInViE0hlcU
	 GezdT7HrFqL8eHPD4QFmS01NknhkgDDN3b9A3Hk/Y+aMTLCm1oIIRMZ9YBJXwo00y+Zb4
	 7Cti4pOn5B9FAmU05zY/0VahGZySbWceov5xYmzvBzK9Js7OjnJEUWF2Y5kJfPMIttw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
	b=nli1M4VnINT5Gt97oBaRF/2uV9wZzEsnAnYxA5gbThTjLLlCHi52C45359nyvAExkqtF
	 EesPAYLFka2C91c41lckFpegh2leM5b6w31dNMmzF045TRyKB7Pedg6nv3MHCnET4uNuL
	 gHnjXSzzaCSWR0cDkOQDWCh8AnW/Dw2LG85fHNbuEVdyzjVBsLiexX7/5nwTETrn6pDfW
	 ng6fXMTaSeNaIAySQ2NLmKJ2XNUU0HDjScEVWSn544TTe2+qZhoA7ZFwFgr4Sy6WRGeLV
	 FHAepg9dqtisbkstPYWYFM/9+9JHiWO6VcIxZrDWIvULt4a9/dwOcQzUgFMRO73SUJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KHeHfN/9";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35506606A32C
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 04:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35506606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHeHfN/9
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso938786f8f.3
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 20:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346787; x=1798951587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=KHeHfN/9OiPRvRMhg8INUWc7WlK9a3MwQx+VTfieK5pd8WCv7IoWQC6IPtAituuBKx
         9RQP/rOgax+BbljXT5c/bxktZUVCp4j/UMybZZCFJQiom5bMdHzfXPytRzRpbObj9s7B
         4SPDFRGkHmYUbEJHUDjbig9erq95dWtR2y1V6QRkMHqfDLsqdw+XlSuCHZ4CP+abj2D+
         Se8GsW3eY+5pUyyRKO+kgO7zQbrWEqocQUteDOYaCw/m0FBKx7FaQFvpKOGDou2cMelF
         R/bQJhfrwMOi6JUFnXxlceIobzVJbYAE4g7jgINMHvKO1NGZqts1fjgJ5br62OUNQWW1
         8k1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346787; x=1798951587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=ouoMci+aQQSBWU/TMooF/bsdJ9kTf44eBBnnWjFHWaRjg4AtMqr88dD0jmjpFAPwSV
         UFIy/K9v2Gxyc321MeM4VDC9hCoens08xKw7CdhvQI3j+kI05Sw0hTuYEUKm15pIIJ4P
         oxW8r4EMN1PDGpVP3s8oMkx3BsDX9iJmivqmZzesCO0cS+205qFRgbp7QpNIFVlqKTlc
         isGGMhqLbtQxEkRQ4rg9dBjmBeQn9dBjfB5AZhXClJd9UmoLMNnwXtZiR9ROc5+mfyF2
         MLY1oG+D6oWNeUd84tGa2XEheAkJV5PZxAjJG+RQzkesdx+5Fkzt/9pzySyLecRYnoFK
         xqog==
X-Gm-Message-State: AB4q+uHZjlPVDHD32PLBs2bbFaM7uD5UsbGGOSZfofsYp/y/8oC3bZa8
	grXg6D38s87KuI1aJzrbmjVoZtPggaMOH+9UZG3utSxlDJMYM4Tv8m+Y
X-Gm-Gg: AZFdTZcshdn9hU+3fqqGz7kxL4e+Fs/oh1Ir4ehEUTde3Jxj5SJwdtf1zL4lmjmLKmq
	vcyric17zY4bHgAZ0hrHu+gM+ZOmb0MjMVn31oZZ0l9LsCHf0aaL9opW/C2QGI4cx7i+YQBwEdu
	+CD3/b7PiWAxmdwrjI00ktJj+ns2F4RplykccL34Gk6KS7NR9zLgOYq7emRdAuwSL+Df/Pg6XFL
	9YTSpcBjgMjxwT4y0zdCiXst+c/6ZtBlwycBORi4t3bjJPnDXUvQi5N6q6nn15qxg/7ZKCdE3aD
	Za33crnxymZUhBsRHlQxv1gHY2PfZjoQLC2GJ24iL/7GYLxtgQv+t2RpvM77EyRIKkWitc9RgXs
	BCdIv1F6grPMkRa/c1VP5/UQ4wlQNmkBGQxLohBwLVgFOpnbzElN2bu63anydMH1Jua5lGJ0QYw
	W9/12lZq0zpLTKpX7FjFNAzQ3gftkz1kIMI3AACLGKonR67W3QvYBXic1PrnOeyB4pygdfarel5
	IQj2pk9xALFBnRf/lewUo/jnhP9qzLDS2VC+zQCfmGBdLV+2xTuh88UqI6/lHlhANeBQVmNLezJ
	rqknAO5xNllHIv1C1bnDA4eu6Jso4gvGJ1cJfLhCTSBDheEAMra2dLb8Rej86zocfNfMKQZ5OMg
	Lnun5rEE7EKxsB5e0JkCAjiwxKQ8CSGTyIbQmGQpAL+7t9g==
X-Received: by 2002:a05:6000:220a:b0:4ef:9836:2790 with SMTP id ffacd0b85a97d-4f00deef10amr26770325f8f.35.1798346786566;
        Sat, 26 Dec 2026 20:46:26 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:26 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v9 1/7] dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
Date: Sun, 27 Dec 2026 05:46:17 +0100
Message-Id: <20261227044623.20952-2-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227044623.20952-1-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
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

Document the compatible for the LG V60 ThinQ 5G (timelm), based on
the Qualcomm SM8250 platform.

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557ce1ef..85635a871e7f3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1139,6 +1139,7 @@ properties:
 
       - items:
           - enum:
+              - lg,timelm
               - qcom,qrb5165-rb5
               - qcom,sm8250-hdk
               - qcom,sm8250-mtp
-- 
2.39.5

