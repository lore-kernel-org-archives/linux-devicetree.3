Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634467;
	b=YY0jCJ52k+c+5cH5e6q/0gRvduhFUNyW2yVku1IG9CYlvz6mip4mFieGXfUkydH1kqhN
	 sYjcl3t9JG+M9dVCLmtvXowli472s61w13uVB2OXeeueyflBZGBwMvvD39aGLeQXr15EI
	 Lb5B+vnV21QbIuQNAYxubgEf6GMMeEEiU0tKkntd+J74iKckosm81R2QiMUBAk/58adVU
	 pXkFjBZP3LGQ7hfFbiiH1GwWsomvR5P/J7QdPZMEWTMkVRqOsozHhkgGMvQeZLUOzrVaN
	 WOhS3E5VhNB2bv5OahiA8dFBoTtIQ/eBQzVzSPU8VBGIy2Sch32rgVp429kuyTLpvpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634467;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CeTLfNU3BIgA8ERHlcNjwTTvn8k1MGD//pQXG+CkmZk=;
	b=H5QimDlrFievhbUN8SljeFRR4abzS10MGGsuMARY341va/cLJmFnjo1P2uesyHXjmru+
	 9jjrYeUUgDLWnG0iEZ70JgnErtiBIfIHzjN1YZrGZV26QpxHk+2yGmE9Zm+yi5QpucL6o
	 gI7iHeVak0q+7ZIfzKFfN2Z8lEtISYhC9l2e9ajfUub9b3NKI/nC/w2TgSJOYgyLYaiqN
	 jhdhkkPclvz/Or15f2ofFuxPNuRR1yBjwShPbIcuf23ahn+DM3XwzdP6vapTwjxETzOSt
	 x33nGn9Ellue0qs1YW4NraKhzdZT7Sf9t/LMTnpFWAB45Ojc2tdoAkoNbpGCRwc/rSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=WZEDnjyQ;
	arc=none smtp.remote-ip=95.215.58.131
Received: from mta1.migadu.com (out-131.mta1.migadu.com [95.215.58.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF5D606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF5D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=WZEDnjyQ
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=uYiRfW969UugaEjhackmLDjtmAwk68qZ6QxMQbBMZGo=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796634464; v=1; x=1797239264;
 b=WZEDnjyQ5ExyyeNQxXwkcdlb5NXPwqJPogbP+rilkRV48xa+p571bSt2QGDWaVugAFlTUYsP
 XUYQm07l+qo7h5zaxGd4Qkbb6esHFENmgCUozcaEUQj1BTD/I+Edm66PNoiBSonSdAaYhnwrIsZ
 3Tp27GbhEQ1asihrandVN+hAgIZXJpQqq7CarEIQIg7xbKzlyFMgvBqvrPR2Rr5SLIH5kKxNGZa
 kFmHtcodiIXCzqpsx2w2At7T3l3jgHIpWZZZUJJ7JUydZppuwNun5+dcd1EkaIElYmT3NrQVOro
 xuGiERx+4zh19t34HmdLgk9ZKvLO2HHETODuaiwuhSdew==
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8faee4047bb2473b;
	Mon, 07 Dec 2026 09:07:44 +0000
X-Mizu-Trace-ID: 8faee4047bb2473b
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
Subject: [PATCH 0/3] Add BWMON nodes for SM8150/SC8180X
Date: Mon,  7 Dec 2026 06:06:49 -0300
Message-ID: <20261207090656.158494-1-val@packett.cool>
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

Prompted by noticing https://patchwork.kernel.org/series/1233922/ :)

This series adds bwmons for sm8150 and sc8180x, based on downstream
sm8150/sdmshrike tables. Tested with tracepoints on sc8180x.

Couldn't find Windows reference for this, but hey it works..

Thanks,
~val

Val Packett (3):
  dt-bindings: interconnect: qcom,msm8998-bwmon: Document SM8150/SC8180X
    BWMON compatibles
  arm64: dts: qcom: sm8150: Add BWMON nodes
  arm64: dts: qcom: sc8180x: Add BWMON nodes

 .../interconnect/qcom,msm8998-bwmon.yaml      |   4 +
 arch/arm64/boot/dts/qcom/sc8180x.dtsi         | 100 ++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8150.dtsi          | 100 ++++++++++++++++++
 3 files changed, 204 insertions(+)

-- 
2.56.1

