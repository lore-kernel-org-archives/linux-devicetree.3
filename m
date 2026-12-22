Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949945;
	b=NOdjpzBKM37CZW83IuQ5dbPrcc4rV/odWAGE5Vi0N8IejL5mRaGp0U6EO5P1+8NlsE3V
	 8MtPkPA6JzJM4jPbwTnb76U2DCKl6GSpghy/mwjWy+vPyWuPGsC1ejAREC54KzcEfJ8cm
	 rgLfGe/hIJ/YS8XGMWGySx4kGdriA28GfEWnpAfiKkRhEnjHLJ2qRUu4hVIeZ1j3JCn7a
	 t2L6LZ24yGtSSXmnC9z3IeGC0RMBORGXt/29WNCApHojdvid6/Sq178M+In86lIkwMVJa
	 Js8WmdLSPirw5KzvLYTw5FA7XBWzxRnoAk20PUxtktn7QBWn5tIufNtPQTMO5v9jgQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=QK5ExwTnaUXHo8Mqh93q2VqnLtDY4eh+SLodHzFtS5k=;
	b=ya+WbUMrw9XtN35pO67KfG9b95sZH6jSFfTtm6NMImkah1zekZhrpONSYwvq6bVEUGFT
	 GNzTakbmMUgQRnYg/Ei2DFYHSKDlrIwXLSfci2HHkUHzqDIkHuEDvgkVAKpb0lWgt64oo
	 E33zfE7CVWtBPmYnaAN5QBS0hePPSUR2l9UkTeYvyjKpWxJI8N5nV/DvC44oZTkrDB+4p
	 cSb2gK0iTIFoXGQRnM+jR1SKNci56wXW9VDcs7bccm09P98EyzJOFJAkT23nfmgFZAamX
	 qsmSnQzsFmTdZt+MPQ4ThyGZmdC43VAPKdgIl0JefUSv0ojKsCBT0ijiYucPTykjibQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Nx80UWWS;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAB1606A339
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDAB1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Nx80UWWS
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c598afac7ebso134862266b.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949943; x=1798554743; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QK5ExwTnaUXHo8Mqh93q2VqnLtDY4eh+SLodHzFtS5k=;
        b=Nx80UWWS5VeiDeR0yDxsXcbSMTNV0F+CVBGh0mq4xD7s+nGXl4/DlmVWIRkgWLSqJS
         PwLdw/8sEGkSDQXK8cK3JVciqFCth/f0RtrpBSmh7+CFScZwewFEdLw3ieBX9Oeolt66
         aWXPFi+TqAU/KWFc3uSEnkqvLKB6Wfp7vqkwa2y176CWZIkyvowKFEL3sgJOh7mzSF//
         oXoWWmUpRLor6MiI10sWI1c0TX3vvd4SHSTm0MVuQZyFiSDsVPO4gKgDbjF7cEhTsfM0
         EsPXqxb5z20nxe2La/iJ34qIjdp3jQVqnPTH48988FG4Is6DEYEj0ShBaOrApvSr87Gx
         gurA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949943; x=1798554743;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QK5ExwTnaUXHo8Mqh93q2VqnLtDY4eh+SLodHzFtS5k=;
        b=Y4iLl0YaybKLx+Zb3TWIou6lZjP07bPBT0Zzn5WELL3MgC3UUjrYj/PtkRrDCUM0s7
         8pNJqRWBQ/ECsOsuqrmn7XHZNN3ooLIeNZBRqomCowmzUz6ABf7pghzT4hdj76u53AFj
         kzykO3jV6Y6JFl4xx4/7jsNfGzeSVLLPyLfZDmPYazRjL9pPhYvVroEen8GB2xu4SV6M
         yzdih2N16v2WRouI5/R9pOqLBBL8udlHyG0WzZCz0440aBT2b0TItehmscIK8W8o2wvo
         vEHV92fqVXKwYefPnxW5HXDlG84gXs7k2ukG5E9+1LmIYMymiAJ+cKQHnpde7jXoDMIo
         5qaw==
X-Forwarded-Encrypted: i=1; AL+hErHWRq2OlHrT/YRqIZsNkU5i5Osex0S98Vg70ECxNnjqWS523+OwTFOok3jA+6UbGKVOFvdUN70uZ86X@vger.kernel.org
X-Gm-Message-State: AB4q+uFoEhXvxKZ6dHyZ/nI9OFhEOV9T/MDqgmjak4LzVLosS2k2eMoT
	Gs/NRx/H/uOYhDvDIfbt2GmifxZvD13ct3QYgUcG2OqzaCGcgvGOFx9SdNeSoA6EwH8=
X-Gm-Gg: AZFdTZekwmkmI482Te92WQi+3jFpD67arH97jVAawKo4APlKmZgFkxUgkBcWtfAGh+r
	5ukgqxeiFraPSpVaEdTpu4U95nrVCpi2rKYMmBUBsuD1J9gmZcyur9i8uoGOMcVqC6mUBYLw3fZ
	NEA3/AnQYZNmDevRE4v95xryCtfKpsKyjUdDUM66Xv44nxRGu2bqqWCuOblFUco+cTd7YFYUlRQ
	JvIuXFMTBpLC96tgP2AjHoSCDYi9st9T23GFUwQgyuiRaNV14Y4/wRzER2/wRydODk45oOIKt+G
	fE7CkCVVZ//0IkUs+6uOAD7FGvBc+cf83duoKlLN9XpdXDI774NW/LYAb3mKZsAUmA9Mbq3RDPq
	DKN7vp6mUjARris2UEvHse+LDQZbCFmdZ/kG5NpZHCh99lg8LG8Us4ROw9ttoxhZ+966mx3F6Mj
	cjkxPw+CsY11LbabxsEQqCS6Zbxw5OBbUqWjcmczZS7lvnQq3qD+Eoa4fIBCu5sdJDC+ksNZVUK
	PmzSe6Ld8zJrWufVMQ+tmThOeilTuVias3gUzmtELtopkkl6qxPXewN1sUVrctV6yGMVrtV1W2v
	syqLNUVQZownQ0vzmenx5R87/zgVUfZRdkX1AUQfak3YBRSbTDIEqksh9+NfCeEw6K4N82I/nTO
	nR2XR0t9mzDfcfM/HQ/Sd/cmLOTTx
X-Received: by 2002:a17:907:7b91:b0:c52:58d6:d69d with SMTP id a640c23a62f3a-c59ea937367mr155251466b.39.1797949943429;
        Tue, 22 Dec 2026 06:32:23 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:23 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:16 +0100
Subject: [PATCH v2 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add
 clock-controller to SPMI device types
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-px8618-v2-1-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=1003;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=eFtROkGJrJ794WR+ES7p5UCq2S8V+n2kTJmxSRUDtoQ=;
 b=mAwadMA5Bn+aSYRwPVK7/VYCObpZssfbz6K3GwhH5pAo/KvnApgg7YRYSTrUu5uQUZTn+8Mb7
 IXXSPtHU9tLDNvdhAHmXbFgWAsr9lCXtkONHU8DMojsPqCiRCYqaBo9
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the clock-controller name for spmi-clkdiv to the allowed subnodes.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..05fe2b7f44f4 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -165,6 +165,10 @@ patternProperties:
       - $ref: /schemas/power/supply/qcom,pm8941-coincell.yaml#
       - $ref: /schemas/power/supply/qcom,pmi8998-charger.yaml#
 
+  "^clock-controller@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/clock/qcom,spmi-clkdiv.yaml#
+
   "gpio@[0-9a-f]+$":
     type: object
     $ref: /schemas/pinctrl/qcom,pmic-gpio.yaml#

-- 
2.56.1

