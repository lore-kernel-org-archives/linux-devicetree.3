Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332367;
	b=ROZVrFIMpb37xCTfmCIt3GMnCSCYGxOUhPFQBXpHnIoNtOhCFbBYzAtbDY6aUBpk0U0X
	 ewAaBFU3wkeQUp+5ICgsjYQLqGuPIdZx5P9XmiFzwpcVDq3sN1OIIJz3o3Y01dDXOd+uM
	 hBWr2fHzSpEx7vXTL31hQr4vg4XZ9JY0vD0NTXxJkHunXxi/+pW84RS+vgmUJRamRiXFU
	 E4xvx5OQeaqr5Nf7XYMAsDwri6oKRDXz21xd7ZLAKIxYz/46t9F2UeCDx0Sk4/jL2eNLb
	 t8Am2gT01PIbpVFYHipmcPHBXM72WA+7+HENWE4Ed28rYb3OVA/VeO7tXo4LP3lqLdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t3GjOY2MYWQgcycYO5MnYqiAMBBLBHdPV4AOnI7clp0=;
	b=c5zaT9fDyZcndtUKRDXgp1cA398JjSNrkAjW72Wp3eOrymv0gGgBjmL9WmA/qQQ6/25y
	 EsIuNVMBT2fugFJxExzLlU0iKSatN7yne40jv7h78ZDu0EbxhLh9LUKZAUB0v7hbXSXg4
	 NcJnaboDotPyVR040FcDOn77uJ6GR/pvNwND4ouGB0zmT6oJmy7cBLycRxkvoUf/hL1j4
	 tOK2iuitBcq/YUnWqwz1pYvXjugz8xsP7pLc9rJiZXrmExrCCblYTm2bpGV5jmIGCsgDx
	 dPvEZWKl3e+IS5NQotQ9/fwErbfRDS8d5XHFuUOXgGy8IBUs1L6ne4neVatMRJSJfFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yq8WjB7U;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0726A606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0726A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yq8WjB7U
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so322604a91.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332366; x=1797937166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t3GjOY2MYWQgcycYO5MnYqiAMBBLBHdPV4AOnI7clp0=;
        b=yq8WjB7UW092j5XU+VcCzLTfogwKbfEmqDDuJlAeXizPePzuim1oAAeslUG7Z+0zGw
         ioF/d+YfbGFJZw0Xsmzh+iqyTuINVVdVAX/utqKSx/S02unGt35zAiit010wblBuu4BW
         ajR+u0okw9F8/PUMVUkzionDAwncByZqejVyMcl5BG/nHq+CMZZqKbemo3MgFlUwz/EE
         tUe8ZPeDVBQUu9WEl1oYb1lHV1Q007TeIbNF+BzWlbrJqwM+t23fZ8DP9FuwKZ1MiSrm
         tAzRndvUe5nQfpiQ4GZqvEN6vxDg6MOf6APmsGRFrM7Nfpl/241Dgz/bpjxs6wRp8ukN
         zDIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332366; x=1797937166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t3GjOY2MYWQgcycYO5MnYqiAMBBLBHdPV4AOnI7clp0=;
        b=0vf/7BKbKKppN7BOx6sqWKDL8NcYeWg61p96h1Lof6r9QLE9A9+4Nan8KN081upSY1
         RlKj1y7itK3SdfKrBipEhz5yca1X12rlSdS5npldwz7UOxftDFDT4xoScRbULadpXoTH
         HZtynt4kF6viv6SfnFwHyUu8qCwdDvkJ7tywZueeHzkA/cuh+mdDzQ0BB6DDatgCdGW0
         zCjtr/X822fcvWZRdyUNMkp1oNhD7jIa0WpNdGrHsfpxTZJ+lLOWlJ1w0AAbezGkti0v
         pzP4nBONg9rKvd0cuoBsMmm4zfBzw9Ng+PBgGkCbIC8BLOzVSSxIpdwz1OV4Nkp8k1O1
         0ygg==
X-Forwarded-Encrypted: i=1; AL+hErHUQT93XjpzgjAil/AExEn6ftAKYpkcYSRIZImlcEwC49uCcFYcY3NOGrwOb/KveXSXAMoJBJzJR4Cv@vger.kernel.org
X-Gm-Message-State: AB4q+uHMHkCnTSRs2xbcYwmHmekeazJQWznMux44FYnsuQsixsIB0Cg5
	ETcCYr7Yuen4d70KzFa2XIy4s1wPi7Z2fhuNuUQzDSXtM569GbEY4HL+
X-Gm-Gg: AZFdTZdU+XRTM51BMlRSGeYrFqrqQ1TV93+4272zooklNnlWfMnViFAR+Sbs8YfDcBk
	m8nFxc144LJlV77J0OL0AFfI6CF8tkItKBYlsHtSG6Gv1nKg55eofzYeXiaitQhd//m8Urrzv7e
	MO2eHVasOPpBRPzBlvTOTWuUuOpo39KXUgRm6EAjLt6ewVx3x8mi8K/NSWvOYBoM4/Sk8ppYKFb
	FPTWEjK8mNIpIxDTBwaaJr4YjjtwoMq29i6eizUt8EyHXLO/pYTLMMOA4hlNXeU0DLndJt7reCv
	6/5b1WN1aa+Y4jo4WZtpMgtdLmP+Q4UlBc3PHStAsFXbAxxVt9PfG8dThp+QatNL+3nQ2/diqPI
	vgJrP/IaZCXk388ohDfPlXrWIHUKhhdhh8VF2RhPFbGJ1g26qPhP3DF33k1rtNVFbWlm9QTUlHn
	PIQURLHyig4OZWGNM5zFchPiuOZoBJQqfsZ0apR7jovm+5U7P9fUm33iUNuCHQJba9Dm9aLKNk1
	4AJEST8oEKicyoTub5W34zT801ntnlqhy7rjK4SlwxM5/qWB0jOQL4/bketgUx/t/hbWj132k6u
	E7rO1jabTWJobqH2xD5AG6n3WFCklbh++IPZaGgpIDWPmiMmfQ3EW+bXtw==
X-Received: by 2002:a17:90b:2f08:b0:3b8:a67d:9154 with SMTP id 98e67ed59e1d1-3b8ea01be41mr8146749a91.41.1797332366353;
        Tue, 15 Dec 2026 02:59:26 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([165.85.218.237])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509baeff3sm15338875ad.54.2026.12.15.02.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:59:26 -0800 (PST)
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>
Cc: linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 0/2] ASoC: fsl-asoc-card: add MR-NAVQ95 support
Date: Tue, 15 Dec 2026 12:58:09 +0200
Message-ID: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

This series adds support for the MR-NAVQ95 WM8962 codec integration in the
FSL sound card. The codec's XTI/MCLK pin is tied to an external XTAL (as
opposed to the SoC's SAI MCLK pin, which is what you'd normally see on the
EVK boards), which is why we need to change the PLL ID in the sound card
and why we also need a new compatible string.

Laurentiu Mihalcea (2):
  ASoC: dt-bindings: add MR-NAVQ95 WM8962 compatible string
  ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk

 .../bindings/sound/fsl-asoc-card.yaml           |  1 +
 sound/soc/fsl/fsl-asoc-card.c                   | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)

-- 
2.53.0

