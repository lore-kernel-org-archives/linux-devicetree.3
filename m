Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854066;
	b=LmxcgBb9EkWyyn3HlxMdoJNtUrLa19oAJ7+ONppNswEN8k9x4CEoTbTMwIeaCbD7YJfv
	 e8vq4A7bsj6RFOoAt1O5C5MukIAj/vNBQz1zSijSGzA9EeDoIY4nxQBYLb3xvl69rzIQ1
	 nuB1fzm3FD65danHd+0VUpjab0yXmCQaogWN+RYjZTHEew/ce5QAOf7goyfDH2PF1n71/
	 d30Scz6vH7doEljkJh/PQN0efZhpNbqbouqShuWPzJTVwIOaY4aulrtJ46QIIb3c0fdip
	 Lj9NdWOuaRTG1s5N+be0I9RP/8K4G8GeJ6/b6MyEprUHBXaQKB/lgxdi8ROa7EcsXuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=KHrBWgeu99MvuuEeN2NI28G+Ht21TMZDzSti36SaPFg=;
	b=CVSQqLO6Hn5hEFcpWBKGFoqpKqj7+wxS+9Nl7o2EJWw+BMrC1TqnH21b+XYSNpA+g9wj
	 HuJwHvTmC4PzMQW4y41D4GRZkvMFbfXl+hoTQk1Dvs6OU0aUHGszjglnFUw3YlLeqN6ST
	 JIwxYTbw62TYwDeuai+A9swqSjkuXWzBbBQkvHeDDypoqkKi5z+cbitfdLUaxUCoLK9hO
	 buysbz36t9r27ubd1cq2uMz9xBOZo0uR3Aa/RhR6uO8FPZS8YPjK7ZlFOZlMdgGMojakF
	 0h9tEPST0oV9ebgqXx8Ex1K1Q4HU0xQR7W1H3xN/QRAawBpz+U+RJ21c9MQ7m1STeVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZj6f4TR;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D29606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D29606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZj6f4TR
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so3378666b.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854064; x=1797458864; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KHrBWgeu99MvuuEeN2NI28G+Ht21TMZDzSti36SaPFg=;
        b=vZj6f4TRmFDh0mULJbCuMaCBchEl2ESahLmjyWXgwfbdjWx1wBsZ+v9KaIf/tn3FQo
         FynxYCw4zQhW0Wh89S/GUtFhkEJ+QS3Ug4kjS6Lh+kkH/mV5+MpBPQci/BxImxnkb7gJ
         a3z3n9RECk2btg63m5B/11AuOSNm8HclwzIpUwl9pkS+hUQ3alVAh432pq0aMk8GuxHt
         7P3crlMdQLzXQ5BsGkL3Co4qORW8AJRYX1hV5z9f1smu+vAhfEEArd8SG3ye0auuaagI
         EMYAE5PjZVDOK3oFKkbhyH0BOq80Z9/Yt9+1s5rLI860HCIJoHdTXkaSt31XiW2wGk3t
         mEhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854064; x=1797458864;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KHrBWgeu99MvuuEeN2NI28G+Ht21TMZDzSti36SaPFg=;
        b=kRzGvHxJt8e1vDlHY+JqotB0JBquyykNt3FSbxTwQg6We9sKxk8HA2TKBy6Er+o4SL
         qOPr0ITeUxPwuuQL6+HJHOte8ZRUlBZqCfWkNC9ry4PNY2gOq9psjQOiEe5k/09s9CAD
         IJaaWYsv2WFe53iZ6cQRa7MgcsiS2tDQOFdQryyfnKO7k//UaTEb3l879bacxwEz/AN4
         i6Zqv5jM5YMSQweFB11XE0pIBRRzH0W6b/qMEIETsOqYmKvrAWiDA7Z3FDk+2gJD2fjK
         1BSnJqwEatMBRdeVRXEWxc5i1dRANe94qZDQjOu0s1rNXGkf1EfpOkYKacLKHrJurzTo
         tlBQ==
X-Forwarded-Encrypted: i=1; AL+hErGZFjojiC9hAkSMHX3uNjpTUxnJyVFqqIGQiiMOI07XCNxloFo+wUuCLt3CPLGx1jOWP8GzUxRkWMaC@vger.kernel.org
X-Gm-Message-State: AB4q+uEvCwDE72Do/Vtp24n9sXITMQx8LJpS/dCNAEsZrrO2p3YcGk7K
	OsF9bE0KcHmBLRedRn1Xdcj2ts/F9pp7YzEYfj1mekX7Wr2SNwQOGvIg
X-Gm-Gg: AZFdTZe91B/aYruREK5y32N8HvrCqZ0t2wodrE8UEZFP5bVNkkZmVanpzhSm6g3gKFL
	kIw1XXwYv2tz1Ws6r2Y6KB3rVDXkU8gRcyW62a8CM/VOKE41y4di/yN8U3jmULZGcJYQzofM/bh
	OM9cwWxP5v0nSWf+lVdXzWuTz+ng6X03whdtjrUzPWfOy5RpPS/T6S1yKSOwKvU5wAbslnSa90h
	BaNth7W08OCnZ/7xjNM/ZBrh+1eLw3Et/tOlDXMniVzhANY0zDsOshIyCPT+pwO3hIhmUUz+nPo
	DEzLu56JYjyaR/sbGWt7PeW80Hl+/dAG5EbN/0wZzSHCpsDTQ0CcBLeafTjN8Dei7a7PKw1BaR1
	PaIy0rNSPi6VdVzHwcKfkKzBuDVTuaifrv1GDPet5CA1OXFgaV/Jvsw0ez6oZOKN1E1P5+i3CaL
	PKRX6ffhsNjK28xjnMLgP2Eh0CPPi9JEH8wdt/JeNtKzO1V/BgmI1q9c207DyfUPBfWX6DPI4yT
	NitxYYAWNa4JUOCNlkE50XlpEAIg8qFQWOxUQKVFPaO5r52ticgpSx80NibrHeCrINwyv5RvvpB
	pqai5grC5e1QWO5hvLifxhGflvh7v201X5cUWTbNH3w=
X-Received: by 2002:a17:906:1710:b0:c55:8bbc:fb with SMTP id a640c23a62f3a-c559642acc5mr259631166b.9.1796854063718;
        Wed, 09 Dec 2026 14:07:43 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:43 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Subject: [PATCH v3 0/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
Date: Thu, 10 Dec 2026 00:07:35 +0200
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33N0Q6CIBTG8VdxXEcDVKCueo/WBeFJaSEOlNWc7
 x7Y2rzy6uzbzn7/GQXwBgI6FzPyEE0wrk+jPBRId6pvAZsmbcQI45SRGgcrKEtH2TD1LfZg3Qi
 Ddzpgqog4cV0T4BVKwODhYd4rfr39dpjuT9BjFvNHZ8Lo/GetR5r//iG+F4oUU0xKKaGuZAm6u
 bRWmddRO4tyKLItJXYpligALpKkqZRkSy3L8gVurKtFIQEAAA==
X-Change-ID: 20261205-sm7125-samsung-remoteprocs-1a0796c50e64
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org, 
 Vitalii Skorkin <nikroksm@mail.ru>, 
 Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

List firmware files needed for ADSP, CDSP, MPSS, IPA firmwares, as
well as reserved memory in the common tree, and enable remoteprocs and
Venus video decoder in Samsung Galaxy A52 and A72.

This version is bigger than the previous ones. Since I have to edit base
SC7180 files anyway, I took the liberty of including the other changes
mentioned in the previous versions - adding CDSP remoteproc and marking
ADSP as non-secure.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
Changes in v3:
- Rebased against next-20261208.
- Moved IPA properties to the base SC7180 dtsi and deleted reserved
  memory region where applicable. (Konrad)
- Marked SC7180 ADSP as non-secure so it can be used by userspace
  applications like hexagonrpcd.
- Added SC7180 CDSP remoteproc support, as well as respective protection
  domain.
- Added protection domain mapper support for SM7125.
- Enabled CDSP remoteproc for SM7125 Samsung devices.
- Link to v2: https://patch.msgid.link/20261207-sm7125-samsung-remoteprocs-v2-1-ee67548c1880@gmail.com

Changes in v2:
- Mentioned enabling Venus in the commit message (sashiko)
- Added "qcom,gsi-loader" to IPA node (sashiko)
- Converted the vendor name in firmware paths to lowercase
- Link to v1: https://patch.msgid.link/20261206-sm7125-samsung-remoteprocs-v1-1-0388e5483ecd@gmail.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: cros-qcom-dts-watchers@chromium.org
To: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-remoteproc@vger.kernel.org

---
Erikas Bitovtas (3):
      arm64: dts: qcom: sc7180: set GSI loader explicitly
      dt-bindings: remoteproc: document SC7180 CDSP PAS
      arm64: dts: qcom: sm7125-samsung: enable remoteprocs

Vitalii Skorkin (4):
      arm64: dts: qcom: sc7180: Mark ADSP as non-secure
      soc: qcom: pd-mapper: Add CDSP domain to SC7180
      soc: qcom: pd-mapper: Add SM7125 support
      arm64: dts: qcom: sc7180: Add CDSP remoteproc

 .../bindings/remoteproc/qcom,sm6350-pas.yaml       |  19 ++--
 arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts   |   4 +
 arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts |   4 +
 arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi       |   4 +
 arch/arm64/boot/dts/qcom/sc7180.dtsi               | 104 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   |  28 ++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   |  28 ++++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi |   5 +
 arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi |   1 +
 drivers/soc/qcom/qcom_pd_mapper.c                  |   2 +
 10 files changed, 192 insertions(+), 7 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261205-sm7125-samsung-remoteprocs-1a0796c50e64

Best regards,
--  
Erikas Bitovtas <erikas99876@gmail.com>

