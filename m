Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668890;
	b=Bad5bl7nzqgozghJphJoMWCrj+WqFYFatqsHS+foX9Q3CgHW0T94kNJJTXxb3v1PuRcB
	 mK/WXZYLLYA/KWAKfhH2ZKrs5xyc35RqlDVv2qOQz0Y/pJGGW+2xVIzEJJKs3gPTvatdy
	 l0/kUxEMytuga46JK3aIq8AO/St4tr2oTbvs4LBp290IkH4XY2iVCaAHmId6tWfme8JOl
	 cAWH84kt/dloaeUmAcu7jHF+PgTibtswomoSprj85CLRJ9IQSNDfTwyz2yPVhjIGfo+UA
	 mikYaEdY7uvz8cDg1k45exwYU1KLijivVMkkUrUi/FgZHj/mAS/QvGg9ELgkrxQ4tBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668890;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Bc18gOe9g0Rgfy1BUquuee0FuWHw7tptbhKNlxqU7HQ=;
	b=zyYushIog+VvKYy99xaXDSr0yhvWoQO3ssR+HUI8r7rdp/WuvfrIJTdk9W9L/xRAZCud
	 4F/VW/rG2FsjtfapcJ5bUkKQQPdcqrZ5cnq1eb8ywTjA7Bls4Ix24nzU9E08NJ/czNA06
	 5ejy7TdW1bH9+IMbV+zsgefNpCLvRetZ/aCAvDWXDXP/O5OeyjCz27Pa7PfdVo1NrvLSe
	 pKp6KKSkCNUTg4VtgkxetPeeNjKTL7D2NkdYj4m7ag9l/mIn15eKJqWNgmade8gzYLA1S
	 e9EyDT6CHwAMvLKgsQpExVkmUyMQ3BlVfxQ6OpfA5d3/WaOeeD4aaqNRP9GCy+Kvd0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=hsuysbPq;
	arc=none smtp.remote-ip=91.218.175.223
Received: from mta0.migadu.com (out-223.mta0.migadu.com [91.218.175.223])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76764606A32D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76764606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=hsuysbPq
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4VtnWVb7Gzi6ZxCzfEx6ihWa0fd2orAZWepyRRWvAoE=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796668887; v=1; x=1797273687;
 b=hsuysbPqIN5Tvl89gXNKnaR60V6/Qu2QSUWWdk864BW/ZaTC6eCxVLiesHA2Qv54XryREzLn
 kxY+i9DRi0GZ7iNoYwApJB3g0lj0U/cPe+x+MuykAeKnB1rdjTMc8ObZt5+srXDFIhNvEJFaqmI
 Zz+tueEPQVjb+24J1pYPwo8bV1Cr/MpKKLFfcsB5wmNIx0NxVKrvaeiR/3revpbrO5YL4W2ODus
 NPHPBizoZ1sKuOAP25avFElCT0huKE7k2Q9tyZYAJLQE7myXb/1N0UJc2rHPe8vDFu6kWbdhsrf
 RGMNLf5VQlaa7+UNhaLNsSNW2pj2I8YzOCw1toMfDv5gQ==
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6664930b3e359cb5;
	Mon, 07 Dec 2026 18:41:27 +0000
X-Mizu-Trace-ID: 6664930b3e359cb5
X-Migadu-Flow: FLOW_OUT
From: Val Packett <val@packett.cool>
To: 
Cc: Val Packett <val@packett.cool>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 0/3] Add BWMON nodes for SM8150/SC8180X
Date: Mon,  7 Dec 2026 15:39:11 -0300
Message-ID: <20261207183918.284220-1-val@packett.cool>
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

v2: pick up R-b, sort nodes for sm8150
v1: https://lore.kernel.org/all/20261207090656.158494-1-val@packett.cool/

Thanks,
~val

Val Packett (3):
  dt-bindings: interconnect: qcom,msm8998-bwmon: Document SM8150/SC8180X
    BWMON compatibles
  arm64: dts: qcom: sm8150: Add BWMON nodes
  arm64: dts: qcom: sc8180x: Add BWMON nodes

 .../interconnect/qcom,msm8998-bwmon.yaml      |   4 +
 arch/arm64/boot/dts/qcom/sc8180x.dtsi         | 100 +++++++++++++++
 arch/arm64/boot/dts/qcom/sm8150.dtsi          | 120 ++++++++++++++++--
 3 files changed, 214 insertions(+), 10 deletions(-)

-- 
2.56.1

