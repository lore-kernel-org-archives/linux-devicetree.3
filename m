Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975008;
	b=vzR7VfJxJJqC+/I7MpajkSbZMtP99Akg3CaOxpOkM0A5gBw6AaopHl4oF1YD2F0OrK2j
	 vKgSsxqZDX4v9oalm+h6PPmbfCFQ0tZPjMDzZL5hErfd/8p/BQEvtaQbB+OhmF/gEQs41
	 kX2p6l3jqqL6mo3SvwAKh8UolU2shXLKZiKi/qBWNJl3b+7LOoeySq9ihQgKoXjGLmR7U
	 yyYCqhiyY/GmmEml6LV+9T3Ghc5MXsRo+8kG3pX4yTsw/+suVZIDVVvoA12K2h5dJsZbv
	 9tC6Wjla1qFN+9fiHM8cpQRI/Qy0ljKDbg1rxXtr105TivUzJaw2waA+k+Ws/jf9+BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gc+vuTvgrU60Y1vtx3T9i99PLyVOM9lmI6WU4diLJAE=;
	b=HFgBu/8yiVR8ePNODCIxwRrs0UbWHVNwgPwoayNXlD3vNg6AMvXR5Zkeagk3W1aKeaGx
	 0kN8z6ewZulr0xbHaBMlMM7gLTRhcM3ny4yeGalPe4lHFZ+zuQnoekiMuQLLvi/dJfMaH
	 NMt5B1wAlL4MNlay4AB0ZNZLUvzv8vYnVLOcv45/t3EdF9UKbGKgc/4CpKz7zAhvq//OM
	 FiKCcwq4Dx4VCfqGy73umuVeIVOu6rGSZTl/SntZt8X415JnYnGr6SRPOTDc7RzxCDM7j
	 EQHfCYXQHysUgblMDvlxykDZ3NIBD5+n/zUEbHwXfWDz50FeZKfExCN9oJ0tiEK486Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mrqs8pAs;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1388606A686
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1388606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mrqs8pAs
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so1320704a12.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975006; x=1798579806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gc+vuTvgrU60Y1vtx3T9i99PLyVOM9lmI6WU4diLJAE=;
        b=mrqs8pAsfeE06rh110BSY0nBGoJlbApaHj3CXFuloWGxgl6cQbdUG+048+vpNdQEeO
         TplB7kQju46RP2hy4gMKzFxzHkKfA4SoUfajYMb8iBFr99RogkDBXC+Fi6OHK6N1hijH
         pYgO3j7qTMKvq7i+QnCwzYQWtfM7CmT6948QGcpMMRDBnp8n0uP6JWngfsfGf5fKtAUc
         g724wHncwHjyAV5oCCRuWCmPj/b8amSyCOZ3QqlpmdUjex4XHdAqtlChtLOk6Woc7o+n
         hq393+MNrdZgyecPVXtKwVLjyudMvI4KIMH78Mwj50McALEHDRGDRZ1vnI8X8J8eOqF+
         dwZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975006; x=1798579806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gc+vuTvgrU60Y1vtx3T9i99PLyVOM9lmI6WU4diLJAE=;
        b=d/eq3798sKJUPEia2uLKjjHWTQ6jRfJi7w2eVNQLkvBYjFnhYXqXhObnD/owsme257
         HeFPFaEN/OTG0tsDgVtLOIlukESq5761oi0rsl529Y9s4W3YNh9pO/ZTWjS95MAmz3c6
         +Y3GCV9tQMHq+/1Pw3l76zJlNXBFWDP76FzRKxkC4WRi2yRLnXU947d74dK6iQmZ3WQz
         zpR3XR6C5aZoQMPCG+6GqTaMiqB6iqaX1fh+K8Kj25abU3pSc0fNPvg6w1iGzOy4+hjq
         aroEucSSBO9f409oJRHlxQ6Oeni/rrVSAC2vNx3h8EB+uebguw1s4PbKScYMe2XiZRjT
         Ii8g==
X-Forwarded-Encrypted: i=1; AL+hErErtNgmkGTKCGwcIjNXQl7PSCr5dfEOWxmo3GXViEIcCqRB2YOXFuDmyNNFZ28KV9FmVvq9kp2/Sl9Y@vger.kernel.org
X-Gm-Message-State: AB4q+uESuGOneVVShkfMM00FIKCAJcRL2vcsiq3aT3AJcGFHjo/BOPOv
	t1gIWq7F9OCGH2Z0nY/AT8re6YAMeF6IKZ1FoFCdirw2Lja6xlUxNL460Ftmn9AQPw==
X-Gm-Gg: AZFdTZcyv2xw6d3ja6keqaetaymYpREyOa0wZZlz1TQBSsU3seRHO7dRK7mBFHEzrph
	W9Lr2dYbJ1vHWR6CsN4dhI02oa0gdr9kLFYJqTrKbAaCACxcGrHABlAKg1z2rMJI6ktdSmFC0/E
	79sBDNvIMeuOACrJC+o/ZwqArHcr45SvfsBoouWmBA+GNV3jrEm8YVEtVZS41aDj1Vpp0eHQW7j
	Q41TcsynDqxq+ox8z/YJil4fJEta6/bPFoq9CUe5S11tKPE/TL0YMImuonVs0QuNQ0QautIGyln
	EqwFKouIgpSxmkafF5K9TfinyqXHfWuyymk56U9wCtb6KkLozmWGE3oj7166+vI5TJGZQCqiAHE
	SZAo/JD0U+XJ27NLBNE88GaZhk/niJ3cjl5972ILmB6JomOjOOHUxYa5P67RU7hz6K7+WQhtlrL
	fL/6Oe+uDpq0g8Qc23qgCE8MvtVc/99b4sRBAI3hf0yUQejdHXa8E7zyWJiEUUzQD0okyW31nde
	z6RFWvHkAWGer+0HidV643LnOvZlbd+vYQikviTJzU4TZzfwlpc+bR/nOKFLR57pQmWpvX9bkWF
	V1VfE6RcfhtpicXp69p3lFJ3NFmk2/VphaI76y00sA2k8ReSBoFnD7pDqTP4Xl5yGw9pyZrwcqK
	Acaqq4WI65L/y9HjZBZ1ciZclka2U7CZR0hqT5NRFYuJye9fzqT67L4sL6jojA75+MKTvUTokTb
	bXFymbAl0D8P062F3Jmx4Ht5t9XoeXmnBc33knGZ6+3AfWOw4P/ha/qZb1pBGTfrN8ydEVCywTI
	Ej0R/3Kcd3xeuGAzPxQkZXXu1VitqCr5rssaK1ew9d6d6GnadK4zzuLLkhjnWfLWaWVcobWfFmH
	dpxsvbRl2fLkQrRJtkfDI+qPkpv5Xjg=
X-Received: by 2002:a05:6402:f07:b0:6d0:fd2c:af60 with SMTP id 4fb4d7f45d1cf-6d2fa0cb5bamr1397621a12.0.1797975006207;
        Tue, 22 Dec 2026 13:30:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm2202864a12.26.2026.12.22.13.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:05 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: clock: qcom,gcc-ipq8074: Allow the USB3 PHY PIPE clocks
Date: Tue, 22 Dec 2026 22:29:59 +0100
Message-ID: <20261222213001.1600696-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222213001.1600696-1-julius@bairaktaris.de>
References: <20261222213001.1600696-1-julius@bairaktaris.de>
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

The two QMP USB3 PHYs of the IPQ8074 feed their PIPE clocks into GCC,
like the two PCIe PHYs, but the binding does not list them. Add them as
optional inputs after the existing ones.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml
index 1c9854a5c5720..75047c00af317 100644
--- a/Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml
@@ -32,6 +32,8 @@ properties:
       - description: Gen2 QMP PCIe PHY PIPE clock
       - description: 300 MHz bias clock from CMN PLL
       - description: 461.5 MHz NSS NoC bias clock from CMN PLL
+      - description: first QMP USB3 PHY PIPE clock
+      - description: second QMP USB3 PHY PIPE clock
 
   clock-names:
     minItems: 4
@@ -42,6 +44,8 @@ properties:
       - const: pcie1_pipe
       - const: bias_pll_cc
       - const: bias_pll_nss_noc
+      - const: usb0_pipe
+      - const: usb1_pipe
 
 required:
   - compatible
-- 
2.53.0

