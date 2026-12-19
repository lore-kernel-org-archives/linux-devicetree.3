Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644131;
	b=OuJ85z3RHyz4BtXsLNTd/kpFw0HOYTOO0eyN6F4xC84aVCghRKq/SXhE2+MBf1vVZEuz
	 Dbxn+BnGjYgQiAYrJu2nJHd3tEtOhX982yc6eWQeKTP3ksSidR7Gw0Rung2HA6ZiUiAQm
	 16IJscTwP6qMkpsZR1O5TJONmiwGPKf1GKoLDFmLX5cif+rQSFjdwI11tXnuLZOMuE5fK
	 ZGFAqeYz8vIqvaD4TnYUK9SOXuVymbkF8R4YxECwIYPkYHDDh3A/qYc0P5DPdJWxskCwj
	 eoyccJDHR3LauFIFXyLBNHg7JPMh0PxqQ0EUXZdeKRjZzWJZw+V6d0/l2gP/f+nJ/iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=;
	b=sOjRxzgn7OsAvuDBhatmHk6IGbOEIWs1DhdjITy1W3my3rCv60J4bCFGU7uqzjOYyTld
	 rpx/E6sKXeotwbASw+EBEkfNGmPyf99/cYmOK2815ADVPIfx8hl4edjCOn88ORatO6QqC
	 T1PRVlHTfsSRD14WUhdVReKxaYjddFP5KzJFiQh+9T+nZnMv4KMCocK9Uq0p5HM3zkuG0
	 LtLrx/BuCMppK805goG3dDJ8qCriL4pi8cUk/LPpzxQAldK/rkhLcCTQs793tjSruuW3Z
	 s3GJqnpJTi75vP9z5xM7dEf11IQ6ZGDHAV/mQo+r+t6sNiGjxM1/I11DtiQ6Th7sYPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lT1Odt1L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=alhPe32Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2805A606A32E
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2805A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lT1Odt1L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=alhPe32Y
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQps63676545
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=; b=lT1Odt1L+kmkNlbX
	YMo0ipBy2ZBF1v+nmySqPhm4O3p3YskJ2me7TPF/+01p6ZPxXSy43t4Os2JpKen1
	YBEWUXShkimkY9jaPYI3FPwiAPBV0EnusbEkEJuq1BJM4dg8o4BUx4YQ4ZO37DOJ
	hALQkZvH5UdaFFl7d8xztI2IdrJXaJI7ohvNDDNVuS0z5GddHtLdKX/w2edKNpeI
	zXllOqekpkTLgYjD3U0FFjgguGgVdBvzg4phN8Ie/ietNO5C1jdwIu8n5Xx9spS4
	xyc4AemFyN+1c3Q8qeWQM516WhcEePoH05xLTt2wIFLWx02rjkHJUttxlH5bR6GR
	O55QlA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb3c8yp8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:30 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd65070d3feso791925a12.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644130; x=1798248930; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=;
        b=alhPe32YotDvJ74MtTixga/nNDqpRjm7c3Dh8FDTT0X6OoUM9QrKvgX2xn5J6Ypq9r
         p4R5Q5ZTJP4Jh5/Wd1HytR9ev79+/wzIjXD/8OoFXALSv2JiUHi3LyAWeM7Zt4fJRe2s
         8IE8GisojgFTZnftDxvXcQuFNviHgew0WcMKOAOTUo6Jo2ZmTaWiYRxprZ+iwER73aHg
         4fgvD+C/UueDiVwn1QVh1rHx8lU7R49EDHfUTtJXJJEQ+fAbZ+NHc2Pc6iUTTSbL2GVV
         jOEDcM27UFjpMFmKo+xPBFMu+mQcefUeAV9/s0AkAKFvP04JcNj30XaVW0koW0EHAfaY
         qpRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644130; x=1798248930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=;
        b=vIOaAdTi0I0xQUo3Q1Wn5OuiZalQlKskDqWh01BjEIwUybdB6BcHXWUcOWZqrQcdMf
         bxDf99Q/uSV67AFbjn/obIFceqih7tOofJQpPvwfN4L5aqpnxn0qF/rC6lRhOJofoBxG
         sZkWZsNJUU+SP6oYDQ54rK88uLZEK3CqYauHcLKZ8p6NsRN2p6lACBjXDiG1o/ZCOq9g
         bIpsaKoWKNqeVDI1t7kWud2mzSTrTzcytbQpqpqhDRQ/djLYbUJbsUVDFNG/JfcD+sll
         nEjxawsdrlXO8uBfKXhDXnGu9BkXca0o6dBumAzqLfLkqZJajQUL6qZryu87cv01T/no
         MAmw==
X-Forwarded-Encrypted: i=1; AL+hErEL8wTP7QKaGEFfwVqnJukeizSgIz0TUbt93t0Kb7GGm45Mbq6ZaT/LyaCM1f3/p5+Q4uSrSy/nU5mX@vger.kernel.org
X-Gm-Message-State: AB4q+uEkJbZ5Sp9dcLF9UffjQScjxgchXGHCDk7ceqhe6eCyzovNH5KV
	us85eibBJn9vE+kwrkFAPY+AjZIhilqsKU653fMiY65IZ7iVL6ApSiH8V3ZSu2gaQhEUMEt3SOM
	rj2CEWxiGhkTp3oAe9oJJzdBS/ltJjXylnKV2Xzy7/ZP1G+P0DDLqoSzWnh6P0TB9
X-Gm-Gg: AZFdTZeFWaaMrKGk5J4/SZXqagJ/PjvEwilnTNHN17R+mcFLihS2yPeyBnKGYaX3zfD
	Vm3qD24Nb9hkL5S75H1QYjKjh1t/5UftEMMqEyktLBCdnnRLAkBNP+uy5DgH/ZvydOv1GbQciEX
	Mr9Qlu0QHF8/j1J6Xco16FqviHELq662E5f6ZuN6HugwgVu/H2/jcJyPn8cSq2bVxrmjkJ/CMqm
	AGs02Ge8joW6uZx4XZMa7bQGFIfeGfcoTBoqJBZQk4iNqIl4+wj1OKSeU5tAccbKtlBAm3e6Y2j
	mnTe66uCY6BS15XMNXFbNxb/xMmjBXj7lThNHlLQZf8N0CGImsIENu368bhGioTWwN4uF5feR1J
	WBAa2zoYLOFMrCEAIn3hmO7JjUwwIRU/3hBnmxjGX9dovGC7B/2SaYSjZ8CU4raiO5Ma5BLo8Vv
	I0k8Y+NDncvrZiUgD7s8s=
X-Received: by 2002:a17:90b:4d85:b0:3b8:b869:4a2b with SMTP id 98e67ed59e1d1-3b9a65f50a5mr1193024a91.44.1797644129741;
        Fri, 18 Dec 2026 17:35:29 -0800 (PST)
X-Received: by 2002:a17:90b:4d85:b0:3b8:b869:4a2b with SMTP id 98e67ed59e1d1-3b9a65f50a5mr1192997a91.44.1797644129280;
        Fri, 18 Dec 2026 17:35:29 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:29 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:42 +0530
Subject: [PATCH v2 06/13] PCI: dwc: Preserve glue-provided eDMA HDMA
 channel separation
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
Message-Id: <20261219-nord_ep-v2-6-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1352;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=f5KfoZVwc0jh8Pqm82qpezqij36eguXYghN0d5I/VSw=;
 b=eU0NRfih01e6WjYeTiHw0fVn17dp0iPbWY+1WahQzMLGIlmTL9ta07ISuuu5tF2651dzB92Hu
 /ryz+PRU35OBctrp9mbLC4ynPeJ7K7kmL7W6DsAy9mLsYSdbYnCnz5H
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: Ywn9FQWsleN1mzzCzzZqPtfEbRZUHcdK
X-Authority-Analysis: v=2.4 cv=Sa9i5fRu c=1 sm=1 tr=0 ts=6b25df62 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=8AirrxEcAAAA:8 a=Lb0v6K7ttqxKYt_8ejUA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-GUID: Ywn9FQWsleN1mzzCzzZqPtfEbRZUHcdK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX4FPKf85Muyby
 wnMF453f04vXrQ77sIQdwmIWV33/e8s0ey/ydChMrXnDF2XxOtOt1L7daXp+FP02VJ5yZaIxH3b
 J1VNmitxR3flSfDlgTp9jc/F2Kt8wv0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX9NCWMCXVbYil
 isYc7U0GX0PQJ5vCw95/l3zAHGYZgeY/A87fucLfhBS+wvuBzkr/CY/pKCq1YurQ+GWTW3cxJca
 cffJ7Kn++R38gs3CdgMR6/q416AU5dq28d2/ZzxLOy/aObmb2zEKR3PaYIDA9xePnmaVfy0b39t
 fjnRfbYYHT+NFuJCJWEX1NQ5Ip06XZAPXNbawItGwAQom/GE0cVE5IEWOlwcz42jE18Jgto9c8o
 fIe7D9+EaiQ7Xu0p4vjGWLrOexR9+R+434I9hwUDGxFxompFRIPGrUGf4/CJd+A3Rb44GqPmvmF
 9pJroOzY6tgtBmbxT0IxMLfIZgVAz70apHKKMtS+exl1CM4y6bFVIFSiqgo/GIgmdvMevjAwbhH
 oWHryrfP5igNUmYKn+2G7Nq0HEtm9Pht7hivKr9SLE+XVj9Bz7dA5zJ8u+tRr8IaaX0aUWr5cO0
 VokAmLZMUE93r+Wzs3A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

dw_pcie_edma_init_data() unconditionally programs the HDMA channel
register space size (ch_space_sz) to 256 bytes. Some controllers space
their per-channel HDMA register blocks further apart, and a glue driver
knows the correct separation for its hardware.

Only apply the 256-byte default when the glue driver has not already set
ch_space_sz, so a glue-provided value is preserved. No functional change
for existing drivers, which do not set it.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/pci/controller/dwc/pcie-designware.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
index b38cf25a8435..3c203d93d4bd 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -1042,7 +1042,10 @@ static void dw_pcie_edma_init_data(struct dw_pcie *pci)
 		pci->edma.ops = &dw_pcie_edma_ops;
 
 	pci->edma.flags |= DW_EDMA_CHIP_LOCAL;
-	pci->edma.ch_space_sz = 256;
+
+	/* Default unless a glue driver programmed a different separation */
+	if (!pci->edma.ch_space_sz)
+		pci->edma.ch_space_sz = 256;
 }
 
 static int dw_pcie_edma_find_mf(struct dw_pcie *pci)

-- 
2.34.1

