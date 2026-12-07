Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650446;
	b=JqETiLnOD+VH8pT5jTQHthEJ+eHCHP2H/ii/H7LFdrFOLXn0h53DA7XBWpOUbsp0YpIL
	 pDbpy+QOLr5VGScQ+oPkweX3JU/G3gNMZT50UThH8E0ACFcbgwE7HOaji/SpIrxnshTG8
	 8KDE8OOUV4uG0ad+QsgXZyuHKtCkJmgiZQ842lYu30MSzFRyks4CeIrrpFywMXd8phDgu
	 rJ1dNtNtI/3xRt1lwzB/SErBPk4J7FzBE50lSm/ff3FAHmuuprlp3bfNr7dUXM6cmqmGG
	 L2r2HwJaPLSWoKMt9XailZwO/PTI8ZmmoYe3JyOAYnKeIxpgwaB55/kNjW7m6jcYhEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
	b=IgwQVsfZpaUjgdOANl1w8rj8pjAYDDVtDLP8UmqZWh4MrMAoHd5XmAIWwD1xgXkgmHg6
	 OahW6BUHIt78piXstiN6oqFwb04OgFBypKwdbeYwddSnPtUcP+V64luik3QRG5OvRsSXD
	 L4f+mxCvC0oGU+3bJMWn/aqqQk3z+pGlIZJotsKxxdGTjNmkv2OPoRzHDXm805TsAAkNy
	 GWHeFH8uSUgPCsV/fJJLROrsGT2/d+GUgjIXDvWpQfK4TwLr037yWy1iPJaUAHup4Tena
	 UcEZGbcR9JAyjOat4LT1h1ro0hip267CpAszZ8cmQONFSEPIrKPcpURsM11M+VGcG2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjhsMe1j;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A12606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32A12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjhsMe1j
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71ac9e15640so2247547eaf.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650445; x=1797255245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
        b=rjhsMe1juNeT+5+SXNrJKk0EsSev5vBdzMDKdMQvQA90ECkfDl2FOmYFoKjpD3rG8W
         CT0z5KqgaSmeiAlVf0kqAHeYGZWnmINsYbHbBtOXTS48YNAGAzM2Z73YJsG9dgmZJbpU
         oJt/a8Yg/BSNoB/7d+97WYJ/8mykJfG0etVsKe8Ut8GmhnJUTJQoxC4CeEYuJTxxqq98
         GtGs0Tk7vbXFc5bjeV4bPH1tVRlO6zk1B3oy9jIgGQiutAx1l9IOQORLROH3F+g++FbW
         STLuskNgt05vR2BpZyn4Y5c48GqH0+EFD26gaarcYCqLPPHC0IloGuyUDYmOkpg7mUH8
         JQdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650445; x=1797255245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
        b=XiXhO1TJnl2OwYytz0ZEYQi08QLPArSm+4ud/YP0x/v+UCfPhFS/h6/NC6RbSGjyGf
         FjlJi+QNkVJwfEQ7GUDfF5eCyL32ZfLWQGPXqRsrf3d1VwpSYNP94LMlmJFtg3fHHjpJ
         hFhnFSaBU5bY+XJ3wBFXVE7KltMpclytiQAlX6QBGcFfWSFvunUvfCM4hOjhZBXtZg2E
         HdBoZLH57OovRMeE4kDFz7T1sZ6KfxqJK0nn9izvSogzIefkVd7txMvr3fE4CqwaJeHc
         zHTaMV1UQjHaxz4WAvd3+mfDBo6uy15LVYAbz7LKECEZkL1d/y8AAJrvaXfTa5y/atQM
         GzLw==
X-Forwarded-Encrypted: i=1; AL+hErFcPvgwdQDGQYXlxqVqlp1N3tZ92pHLeA5rGcSQgO92/+aDv/ROONtfKFj5J9UKOiOZ1GO20vOeTN/1@vger.kernel.org
X-Gm-Message-State: APuU4Z//6YkIHGTvcWETTkwDIMwoysAspEXrP2cHxFcch7UtAHZoTswO
	Ov1eoTBF9bNSCC331cXR5NxVZ4jLsLE5A17ItceXywfZcWZ7JB0IIh8q
X-Gm-Gg: AZFdTZcStNdwKF1PKOh4haZPD2ZhhFigtFvDBhCjMkpBGlG7MY32Jy6YSX+8Hgr7InJ
	RtJuJzwE6rEikcWqeEgDdMP2m0MBxKdTJjzWo2SxlRifOCiOcAHiIB/zVIIkHCC6ZNSsII/0DuW
	8KNdt0eaNwnjdCViMSHW2lMG6pqeh3F9qGUpQVRFCTELydfifxkDwW7/qwSo2Se1esSJV7EK6az
	AryxaesoBnsEDmr45lQixDTcfaC8V6+3pI+rBmF3eabKHzXwuddd5kWxTs1v0gqnf3XKDXZKQZw
	l6npC8garOOcq9owYT2iIMmTS4osDbRQQtpjlk+UtSW+41z0VFszEJ0iKZk6AzkL2X+ij5fAL6L
	o7cbMao6BzW4gQtciMqNgkrWeAOJJ9WOGTNpKsyNSV1BE2jqcI4t82st5QvvQ9JyFLwpK30kaJO
	i/VMWEb9PvqE1NSZY7Dr0xPhtCE32xi1GkVowYbJKHxFDRTNkFGoLHMBunWaUphPWb0xDPQikCv
	im20VcbIGVC9ZVqW1QV1cYN5o48bH+6JJJYrjIzQOm5OebRNatupc5HZukVdIzDdX2r83KYF8nR
	rhQQZNJ1w+jJBGG7DW16DvzC6Gl95Moy3P1yHLEb3I1dS82y
X-Received: by 2002:a05:6820:1606:b0:71a:efbe:ef1e with SMTP id 006d021491bc7-71bf1acf201mr7848402eaf.8.1796650445258;
        Mon, 07 Dec 2026 05:34:05 -0800 (PST)
Received: from jeffmr (63-152-9-78.cdrr.qwest.net. [63.152.9.78])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beef0644asm9534828eaf.1.2026.12.07.05.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:34:04 -0800 (PST)
From: Jeff Roach <jeff.roach0@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 1/2] dt-bindings: arm: qcom: Add HP OmniBook X 16-cp1
Date: Mon,  7 Dec 2026 07:33:40 -0600
Message-ID: <20261207133341.6866-2-jeff.roach0@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207133341.6866-1-jeff.roach0@gmail.com>
References: <20261207133341.6866-1-jeff.roach0@gmail.com>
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

Document the HP OmniBook X 16-cp1 laptop, based on the Qualcomm Mahua
(Snapdragon X2 Elite, 12 cores) SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Jeff Roach <jeff.roach0@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index badf99e92d..ca13205022 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -213,6 +213,7 @@ properties:
 
       - items:
           - enum:
+              - hp,omnibook-x16-cp1
               - microsoft,surface-laptop-8-13p8
               - qcom,mahua-crd
               - qcom,mahua-qcb
-- 
2.55.0

