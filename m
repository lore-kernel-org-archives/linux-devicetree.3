Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668321;
	b=hJIZgk4Yk9F4AxHo6sgm7gciboABS9J+gQoN3fV1iQhSS5+E7y0sozkEpP2NBWXedy2m
	 4TB6EUVugLloZBTwOYIFUB4rBRlyH/rvaVolujdlYzVYQvg780LH41QrUAjnXiYGwCFH5
	 iA0jRqePE1k2z/gZhxRYnEovU31Kiwt+2xyH+pZ1r+5te9vsTo9leF8SikxMgZdVUccp3
	 YaFRGoGvnx1NyOUiQ+9YgrVnSgLumEnN3P4DJftj7bTmdnEfl4hpICu9nCFNHWOSyvcOh
	 f3sKKPwgZY42DdMKsR9566kEcY7UO/BsDMj0EJQEmhuDUh5VsXEYJeASy4ocpW743cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RFT6hQ8L6rVOgf9oXM5/AmpJyNHMvyk6C1zr/9wA3Dg=;
	b=0Y75VmCqVdnmNCFLPRquN7Ju7Cs94c9bVqfrJAassKcg3fwguDO7ygWdPhoFiwR0CGN/
	 XTStTnW0GSto6ZCy4faeC4YSkY4KP7K4xvTLd8GLnAGLqUIbqoiFUqec9PA+EkBPpGLSx
	 ZsqtmPzEWoNtBdRZ6QcEIFz+HKr6WIZtXxdfWhBr+Xy9A19Sefo8kB4jdIDqIFkxB3vhw
	 53RLN7cSocljobNSfg4TINulpp4byafxVxpEoLz9JtNmGKgqWzVbuqh4FYMoqizkzEwuh
	 gJaxmR1GKkJNCA2Z7ouKxF1sW/flgMlFmiPRK1IlPHIxx1Tgn0oGIHcVTW3paOUzb7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVk25M5F;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08D0606A685
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A08D0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVk25M5F
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso3420189f8f.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668319; x=1797273119; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RFT6hQ8L6rVOgf9oXM5/AmpJyNHMvyk6C1zr/9wA3Dg=;
        b=mVk25M5FJicejDC64SulbZMOmSdYL9KzNO6CLNHKuDJ97tAl+VxnMEExx4NcXnMBMv
         BQwSgfyGEJQP4Y9Gu/debrpvLSMkYntj2o0OKndA+RoBPsDxOO+Ewq6tt9rNCqfh+UuE
         rP40ybMGU9NbZdNjmjIGlbs0JP7nr2OszqA1DgGFrK59f6m9Xi/ssOh7pHayGp03/OUx
         VJ5MxU0Oahswt2uLCq1pAwSVgMp0Y1IXEJil/rmmtFHatRuMDHoQlinQPmt/X9DYYVI1
         TwjtcWgjBVTPRWgqTpRf21DLvGj1IKZRmTVQTRcgjKis5eSreRr13c4hFu6gT1SdPMt9
         M/ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668319; x=1797273119;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RFT6hQ8L6rVOgf9oXM5/AmpJyNHMvyk6C1zr/9wA3Dg=;
        b=iiAQbX4vqWiFiZle8tgdRXZmEjs8S/17Lkii2egrbqNtOuclG23IdJG4gSMi8fuges
         OwTZ1Q9RpKlRPT1lIVQ/sG0NvNQiPNwDK5GwK+xhALeqPwnafMEzzf3l738sHuhyatTH
         oV4eBValMSkz0fLFk4jop92IW9jkv/M1LAb++3bAX7tnTJUEVfISG4ckGBwV4EV1LW89
         xPvzfGiqB++LR6iqYnIIlnVkZu2Ux01yQiVZG/qBqELmxYLAMEPC/PKj/3IKG9I3kP4W
         2qKYUis5+KhUsYg5o6XpUpC+QNv163pM4gGRI97N5GEJCrczDhQ+4R0I+r7ukxO8IHQ2
         jBQg==
X-Forwarded-Encrypted: i=1; AL+hErFT3yDWwtO7gTTvrv/mmKImVSIi2F4CcieShTdIbJhLXlzarMCWjlppwHeuZvP8hzgsp6Y1KE1VHi28@vger.kernel.org
X-Gm-Message-State: AB4q+uHWRMgJnduwbS2/TvDoKM71fRBVmMtHSmiMLublBkYshKaWkJ/3
	eBYMYcDJ9rRslWRKmZyhNFJGvre1QVX4m2Qlj5dhbiye4SiB3KaPf4xW
X-Gm-Gg: AZFdTZcLKKwkaoDyIfUfLbz4MP4NiGmwM5bzqrAPTb3yHcNNXia5V15068y9I4GWRho
	jatiydAPfflmmMmUR5CmTE41wvTh8ud0F97jsxE/iVHoQTxU87QJGrvlzGPjI+rTeM9luk6i7RO
	q0DCW4gm2z5/Sx1TzUS9b6ApPctggdsOpkM8yqevco5noo/BvKS75uIQexFbZOWVOQYkVXf1IDe
	7I4zyEH0IoWtCVI0ilVgyAnU9aGnXFONt6KqmQLbliPH4DH//qFeH8oti6TIhaA5dYjiBz4xZ6H
	H/RoL6xJ7qajKYxvcW2X+arHTln/nS++Y3LG1gWovb48+9fH8eN7bS2cFu2mBLuYNQgfB7WvHo4
	6TibRH5eU2t5xj3UemWDv79WIk1FPuHM0YTxlLHFESVDGTTwV7gN99XS6zAq9SibA1MdSA4mpcI
	5uq0w+xliV2mXhdwxMDfwjWydKp4GB2fmPeJMVHyxT70ao3pMRTiE42SGbKQQwKqceMBcuDZz+L
	gWHD2viEaCnYr/K0KKHTQjFYReTwQj7dlukc6oPu6gkAk6U1FAsCOFSNjpkwNIRVgf2INNDsEqf
	l+MyvlcNw2M5ubKDko7Sh1PNje2F4RcOORMzhgj7LtwYy9gUPlxvkjP021+MCdcE
X-Received: by 2002:a05:6000:4518:b0:4ce:53bf:f78b with SMTP id ffacd0b85a97d-4d1e2a133cbmr15038731f8f.4.1796668318736;
        Mon, 07 Dec 2026 10:31:58 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:31:58 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:31:56 +0000
Subject: [PATCH 1/8] dt-bindings: soc: renesas: Document RZ/T2N (R9A07G076)
 SoC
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
Message-Id: <20261207-t2n_bringup-v1-1-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=1844;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=c64g6fYCJfZ5W4jpVg0SSMG7AyVFqGhfkIXgjD43Cq4=;
 b=elDl7u1shkuTuYopIR1uZHu62oULEwqArCrsIjjbGjGLqVmQ4ERTlHTt0e2FBPxfa2OpIuozR
 hn6CryZVsqQApK3aIt+PByk7IQrcV4mnFYQSvwZCdp/skdpvROWqCf+
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add RZ/T2N (R9A07G076), its variants, and the rzt2n-evk evaluation board
in documentation.

Board documentation link:
https://www.renesas.com/en/design-resources/boards-kits/rz-t2n-evkit

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 Documentation/devicetree/bindings/soc/renesas/renesas.yaml | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/renesas/renesas.yaml b/Documentation/devicetree/bindings/soc/renesas/renesas.yaml
index 1673005a3d93..06a89f1c3165 100644
--- a/Documentation/devicetree/bindings/soc/renesas/renesas.yaml
+++ b/Documentation/devicetree/bindings/soc/renesas/renesas.yaml
@@ -572,6 +572,20 @@ properties:
           - const: renesas,r9a07g054l2 # Dual Cortex-A55 RZ/V2L
           - const: renesas,r9a07g054
 
+      - description: RZ/T2N (R9A07G076)
+        items:
+          - enum:
+              - renesas,rzt2n-evk # RZ/T2N Evaluation Board (RTK9RZT2N1C00010BJ)
+          - enum:
+              - renesas,r9a07g076m30 # RZ/T2N with Single Cortex-A55 + Classical CAN
+              - renesas,r9a07g076m35 # RZ/T2N with Single Cortex-A55 + Classical CAN + Security
+              - renesas,r9a07g076m37 # RZ/T2N with Single Cortex-A55 + EtherCAT + CAN-FD + Security
+              - renesas,r9a07g076m43 # RZ/T2N with Dual Cortex-A55 + EtherCAT + HSR/PRP switch + CAN-FD
+              - renesas,r9a07g076m45 # RZ/T2N with Dual Cortex-A55 + Classical CAN + Security
+              - renesas,r9a07g076m47 # RZ/T2N with Dual Cortex-A55 + EtherCAT + CAN-FD + Security
+              - renesas,r9a07g076m48 # RZ/T2N with Dual Cortex-A55 + EtherCAT + HSR/PRP switch + CAN-FD + Security
+          - const: renesas,r9a07g076
+
       - description: RZ/G3S (R9A08G045)
         items:
           - enum:

-- 
2.43.0

