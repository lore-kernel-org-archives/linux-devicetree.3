Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654307;
	b=BvWuQWNFLH57gOQb9Fx8IKJQSCa1FGPSw76oijXAut/P0l3IHTgOzuo+m3hNXhcFn9V9
	 U7MmSstjFWV/xxhsSt30BLpu6znXRRj+OiUvkIEAYmd8NS6Q0C6sHotQLELgp+9hyFLGt
	 K2djqn2tFetGKqzIuSAIx9EZSnOPo9ADo1pWES7pywD71PR3JKkyX5oxW9RgDcx+b2pU1
	 ksa+r8VvcXWCeyrFhNRCVWv6PALlKSnqQy4klP91FaD0s9T6s0YKzOjEk/nJuG6aWzwj/
	 V6j59NjTX/oPJirm3f+PpaX9WubQc65PkvngOXhZ26vOYKPQpJjGs00VdCOkHRpTWRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654307;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=mdOP0z3+sVk1w5gVVVaa43L6hLYgJT/qh1QqEg+IWIc=;
	b=3K+42bjcfGTr4sRDQV1n/sQmIBXuI4su778ur85dSS8SJbWbKcdveMGmset7Ow79VoKP
	 NUfEOoEYcpCxT6U8E2KSTpSY8J5eAG9M7idf3oqRH6etn1Mv0PQTGr3iMXwP2bPgLL5ay
	 K6sriRpMd834ZwLdnFGv4cPg7QaAaMOm7HmzEoUo60dmoHe1Qdyq2PugsqvjYH1yXz2w8
	 vXPKYWPisfNLmzaufdmPUl8EcjnOwmxkW8jGZITR45MB7sEJWqe2mwSosaZxewAirsf68
	 QB2mgIDUnVL/5Ppji2/PnwZkMxxKq6sohPsTxOyuqcs9/OilTkDGwsdtTP+qII4KyyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FU98jYdx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA8F606A330;
	Mon,  7 Dec 2026 14:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FU98jYdx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796654306;
	b=XRGYuFZGJbpp4CE19GYJtm7WPzDKUC5+c02xDofKv2fnhyMKSnuHNc+OtH+PPKjtopoi
	 iqUz+AvP8AUR4IqDVsKXQJQ7cIyfMxCGh1z9fdkzkFZVpfUDiWkyXgYnnw+89LkyQpt0B
	 EYIVSmZGOyoNDRsgJXhdJ1SmkaIj/VGIQ8AX5Uoy1+k6z5mizMJs7X2TGgY6FycO7iWWD
	 jJUv4fYcKQM673pH8X7z3wIghfMttwsLGXwkldJEpA0ojxGWpGEl9yyoLhRkEIjf1Iqep
	 h27L0zm4N/BRl0mcnbsi0AqAHSomy4HFyc0P47eMyMcxzrPMzhbBKHKKu6WlJbCbYHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796654306;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=mdOP0z3+sVk1w5gVVVaa43L6hLYgJT/qh1QqEg+IWIc=;
	b=IVs2dxlnMhdrNcOWjgVDAsvh9jjiZZOJBcMZThl3GchTppNzMepyZuVG86RS1Mo0bRi9
	 +8/p1C5ntWBrTKZCJDWQ/X9JaU3fK5lmhzuh0CpcRRCuu/O/RqRGRtIkloR5Q9zMoImXR
	 U1mFC9CyeV/43RD9ANIBAzPKIYjez6XZZnepplK9X+vYoMNXeRBzdhSRRo6TgEMqQM/mR
	 ujXOnxRyccaCr7bAl1YL/IjZJQeVylh/xtmJt8c/RE6XqYG10eZL/7lPn0ekQ6RXg+1aC
	 thUEXvmeK8IObgCOcUB6YpnmUIKCbUl52rOCZpo01w5XlTSHGybiHcqoCBi7rBklbpA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 238E21F00A11;
	Mon,  7 Dec 2026 14:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654306;
	bh=mdOP0z3+sVk1w5gVVVaa43L6hLYgJT/qh1QqEg+IWIc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=FU98jYdxoB0oQISwUocQB9n2efFoqnwm287yUzusvLu4/89A9Wq5xYZC7Igs5wA5b
	 KN/mqOwkcwT24ISh20qzEtok223entFy2It9DNEGm/L9wRons5+A2lStjFKY+WT1gY
	 b7Q3vnWsnTJq7o49fBXdV/ybPuJJvqoB2DiZ9dY8emrwHif7GIlp0Mn9t2Vl5x1auX
	 Nl9vcH2VYb9T6uyin9e5+32LhFIeIQeOAZcKGRGEJj3HLcXuvyh/Yb89LpYCfd828q
	 P5aj7+3NhHEHHXfzXxAed9LX025sGYzF4l/Y5oJCt632DMQgpyAc7kegb1epYcXOb1
	 wegqIJn48mgIg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 876CC50D97;
	Mon,  7 Dec 2026 14:38:25 +0000 (UTC)
From: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Subject: [PATCH 0/2] Describe the PCIe M.2 connectors on the Lenovo
 ThinkPad T14s
Date: Mon, 07 Dec 2026 20:08:20 +0530
Message-Id: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CQAxA4auQrm0ylB8dr2JcwFCgRpBMgUAId
 2eE5bd4bwNlL6zwjDbwPIvKrw+IbxG4tugbRqmCgQzlMZk7Dk6wI2y+azd5rEbFjMlaTh82IQO
 hGzzXspzP1/uyTuWH3fgfwb4f7bEf53UAAAA=
X-Change-ID: 20261207-pci-m2-glymur-dts-5e299e489320
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1499;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=xrrek5twwe35hZhwKKuSyW3xXbuHgRy0eiVhbOlLqaE=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrFsTeM3LQjRcfsiQLjrZGxIYu1gNzdzvj7+Xvt
 9+v8fBoBUyJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxbE3gAKCRBVnxHm/pHO
 9eilB/9TLWZRU5b7wxRS9gFtukZYD5MXHeyGmkmFt7a0TsnUED2YMtMCEdkTR65IxRPv/f8qPJ+
 YGlCkJjBNFDLVK3Ir6lu+Pm7kXRvZApYn2lcL0K2JB8Nkm6Cetmj7gorcICc0i/5a+WxLmiKWZc
 hyqMJBQorAuImUezuU55zO1JB8Q9RSifY+Fl9okdFMo1KiRoPixeU/Ox7uO+csj+OvBnzUUDT46
 xgbHB76yve7U7hqn8w8/BTYtiFgUc4NVfdqzxG27NOKpTlfIhjuzOgjGFP+noMMCRMgnN6sOcCs
 a5copFWfDC7NplMDnkTEk0qUHgCrtMW0aY7zBBfr0j+Vu8EA
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Endpoint-Received: by B4 Relay for
 manivannan.sadhasivam@oss.qualcomm.com/default with auth_id=461
X-Original-From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reply-To: manivannan.sadhasivam@oss.qualcomm.com

Hi,

This series describes the two PCIe M.2 connectors present on the Lenovo
ThinkPad T14s (X1E78100).

The first patch adds the M.2 Mechanical Key M connector used to connect the
NVMe SSD over PCIe 6a. The second patch adds the soldered down M.2 1620 LGA
connector used for the WCN WiFi/BT module over PCIe 4. Even though the 1620
LGA form factor is not defined in the M.2 spec, it closely resembles the Key E
connector by supporting both WiFi and BT interfaces, so it falls back to the
Key E compatible.

Both connectors are modeled using the PCIe M.2 connector bindings and are
wired to their respective Root Ports through the OF graph.

Dependency
==========

This series depends on the PCIe M.2 connector bindings and the
qcom,pcie-m2-1620-lga-connector compatible, both of which are already in
linux-next. Hence, it is based on linux-next/master.

Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
Manivannan Sadhasivam (2):
      arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s: Describe the PCIe M.2 Key M connector
      arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s: Describe PCIe M.2 1620 LGA connector

 .../dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 123 ++++++++++++++++++++-
 1 file changed, 121 insertions(+), 2 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-pci-m2-glymur-dts-5e299e489320

Best regards,
--  
மணிவண்ணன் சதாசிவம்


