Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160946;
	b=XrVCiO6JTYhPN3+PLyR/9MC+YcbDwROTDuCE46mjSjZcvLWvt+Owdt45ksW7A3o3vZbJ
	 ayXXExf/bBeCmuR8ogeXOFXZqPptKyL1m+w6FFyj5/dM6ctGR+cx7ky+dAI9KmmAJUH+v
	 QhznvjWrSsMEG7yViX+pLHZoH0Hj610eX4HNNuUdKdHmJ13CYODI9FEydFKzek0vNa3gU
	 vkbWIkCbQradfrI6e30SLXBAtWuwS2H74t1+srPWaVqEqdPu87oZBiSHLvXZbGwt9eqhh
	 d33sBQ53ushRfsYmKX7D6PZk4KmfDpssiamF7/AI9BtqjKp63EpxOONY2/eqQpipA8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9hCcfcCpxMg2OYEDlRI8MHCLXpKh7MW101JOt5yhOTg=;
	b=BOnbBbsnzp2SimS7kQAUebL5Dg7yY+4/5exm57euAukgjz7xCLYcl4gmUJOCgCh+4ARO
	 OAJ88bBNHsP64e9YByO/VB7OupIZobW+WCR5pHKLXgcRPnnmu+bg8vdSxkJi+o2g0GyZU
	 q1NWdRcc1R1vKJncXiASERRwRSpzrO8/zq3vdcEcd3NlLaEOpam8CcHD8uGwUJ1cp14jc
	 0CdJjQjJyWiIFpX1h6OlWemOlCQ+fpl30VQZHthcn/d46YOepFGuXKzX2+fR/NiEdkwon
	 BFIEPc02nyBR+HqBgroO/xJmkB8BJX/Re/OFm30dz0KyTzUXvmGDxfqV8c78j0KIUEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvfolFPN;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EEEC606A327
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 21:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EEEC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvfolFPN
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2118735f8f.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 13:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160945; x=1796765745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9hCcfcCpxMg2OYEDlRI8MHCLXpKh7MW101JOt5yhOTg=;
        b=mvfolFPNAuCyR7HBfpFTnR1J6t84qi4JwnLtygoFz7dvNMM6ih86L8LFvPIHmeMO1V
         NEXFyieck2QEPGczo6+ywAGwHXNJUS5eMhXaM9UY8wh6MZ0AdwVoPG5ho2l1lml+AF5W
         p0s0/+y5bnnua/dAtO1uliNlB8VREAdhBzRqt3JaC+HEEN4RBq6+1aBnf5vlz202B9CN
         AJaYnTvp/keaCpBqFBX0NG1NoIj8lVg41NRnW7C10DAiP9xuDgmHSyFEiNzdSrkbQQwa
         BV91xrlIomYMiRRe0NH833Lp26+uAJOpu8ys8Z3gmfLUgZlhA3AVCZJH87UAjTH6YJuE
         RgOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160945; x=1796765745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9hCcfcCpxMg2OYEDlRI8MHCLXpKh7MW101JOt5yhOTg=;
        b=cR9XO3JaVO9vkjvyWasSHqPjhMl90qc0lBamioSkoXoUIAeppQjg6kMPf5f+4r3Lvy
         c0BusLBIKvluMcJc8NsDByYtXxAcDW+eg7Gj0lv8JUDt+Yk1u2HenK1FJLdSf/NZ1ew0
         t/8iP6OEMUk9lfqWogC/zflZC1qbigK9uEH635USTFPBCVpIjeqedD6fKDNJ+Ap+HKJ5
         7nK/WY1I+6TKyNLKUkak1+wAuPBr6TsvbYuDkVpjvF5GIRMEVhrpUFfMo50q6SVwtXgI
         mnvzufvHEoBftl0kaVmyicl6T9gkg9sjeIkoDfdwCM8IFoxYsWy6/t1qcHp6d+YsFMw7
         nojA==
X-Forwarded-Encrypted: i=1; AL+hErFQDTPU17LvZ40fK4PxhxkVXB041odDaZrV0CGQwNzvXavX3G1o4KadDL1tH2p/jrIMn2OepmGTySOz@vger.kernel.org
X-Gm-Message-State: APuU4Z8VaHjw5mJJC0a3zZ/5WQUkZl8c4rHYbp0RfXzmhdrLyKC1mubL
	pIDYCZ/j1kAJjMnT9wP/b2MdJEHOPOs+PrYI09/7k3jM8E4+sC9HkY6q
X-Gm-Gg: AZFdTZfyVoRlLVv/eEdA9hp7oOO5kIQYLgBs1TVc21IwtaRKMKTvryKF8YkhJNEBfCm
	qE/ZGI/5NqiTbg9va/e15d60PUcikU3hlLUd8TctdoF3B7f13EgcPInEpnJeHc1C3UASFWqKTMg
	Ck9TNoWmu6jeErWW991o//FkYdc0mWf+ojuo/yIF0mTcblK9gF/6P0vZM1xUqpfMhB+jEMbDu03
	fuRrjMpiqTggX05whn7PEKOaQdVWFm7FFB4wEAJIbQ+5Y2PTKDqNncr8eYZLwYQhPyxJxSP1k2k
	Cb0Df078JNdIajdxAxHy0NkeC7IrfUknzNSxo/nr9S+2G7dMy/d4HyBmF08TvYskn94rgcEF4EO
	GgrkGhc6z5ZaVUm8S2FB89lcwXjI/t6fYrrqaEQB+GMtkAVQsFxASx/uvJrKeefMAU5wnO2tla5
	YXxY5fV39jBAbXeliFvfqgcAUuvGa7Mx0Lg8RE0JqerImuHqo6yk+R/JlUJr+Mm5BI6noCjO047
	3BeWO3Dir1alKoAezjCCCDasRPWPzrV6hVAQJswhW1IT/+S7y/DxE2pDgA3TgZrRUsEkgxcpWLq
	SZWbj7hYUAZAKb4BEopAGP+aXHPtXwLRriqZJhYovtEKjvIIoIq59OQ5GTlcx9E58TDvfpl4k7Y
	UQE9j3C3yN4kejs3Ynr1kzQrITLRpozUUvQb3X/Th0+/e94H4G/USoWC5I64YD+isOJ/YjdLp9T
	worpxLGM4vGxn+W4uI3qaof9EERZqA7Hy0E7P5txWhqCeoTevsnghNkQ==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bb88938dc9mr802113795e9.31.1796160944658;
        Tue, 01 Dec 2026 13:35:44 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:44 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 0/7] Add APSS CPRv4 support for IPQ8074
Date: Tue,  1 Dec 2026 22:34:13 +0100
Message-ID: <20261201213534.343361-1-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add Core Power Reduction v4 (CPRv4) support for the IPQ8074 APSS and
connect CPU frequency scaling to CPR voltage corners.

The first patches document the controller binding and add a CPRv4 power
domain driver based on the CPR3+ work by AngeloGioacchino Del Regno and
Konrad Dybcio. IPQ8074 support adds the calibration data, AC and HK
speed grade selection, and array power mux control.

The remaining patches attach the CPR domain to qcom-cpufreq-nvmem and
describe the fuse cells, CPU and CPR operating points, and controller
in the IPQ8074 device tree. The HK10 boards include the PMP8074 PMIC
that provides the CPR supply.

Signed-off-by: Robert Marko <robimarko@gmail.com>

AngeloGioacchino Del Regno (1):
  pmdomain: qcom: add CPRv4 power domain driver

Robert Marko (6):
  dt-bindings: power: document Qualcomm CPRv4
  pmdomain: qcom: cpr4: add IPQ8074 APSS support
  cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
  arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
  arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
  arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC

 .../bindings/power/avs/qcom,cpr4.yaml         |  127 +
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi    |    1 +
 arch/arm64/boot/dts/qcom/ipq8074.dtsi         |  219 ++
 drivers/cpufreq/qcom-cpufreq-nvmem.c          |    2 +
 drivers/pmdomain/qcom/Kconfig                 |   22 +
 drivers/pmdomain/qcom/Makefile                |    1 +
 drivers/pmdomain/qcom/cpr4.c                  | 2314 +++++++++++++++++
 7 files changed, 2686 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
 create mode 100644 drivers/pmdomain/qcom/cpr4.c

-- 
2.56.1

