Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330948;
	b=r5j6mRxHcmD6fs5q6w85BinAOy1Kxm1CbHn3OeUxkrMr0wdXSBwP9hb53WcWtzYHRxTK
	 BfcuWg1VImM1+5Kqu5cX4uZ6KEqHZ+d7P7gEUnQEkkFqD8kFh4xU5zSo4XG7m+19h7/2+
	 8ypF6o+vhL8v0MpjuXtRI79qMFLqNfA683ap15Nt7Cgi1Zl+pFpGSFZiywvFDm5xATFKk
	 R/nglKvHtCAjfueDOowtv8GTjBi/eh7R9dRuyNiYk9Yu1vCP+YiOkhXmqJjk6sXzGmNw6
	 3rHaHYg3qKGLqihgnivFmLr1007xjeZIhlg1X2AGTStn6XEMNsJQFMQO0QRVfvSTGfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cveZ06zMKutY1l624u+JeN6MwcH9gmkzih1DBskWkWM=;
	b=uoUOWGUJCj9U4KwZI8M06G7RNm9emkDoAyFA8Kqvdh1KdzpeJiXHMkhSNBRX1eF33k4T
	 JlQZyKRwhejsNBIkBo0pkPBxy+Pj1+0lpkSn5MPpr0xQMOwqaMS7pnh2/5Q+uakzA85Mv
	 +GMEJboBeouRNP2p8OTfqCk05gw/64uwjtn/w2f82qn0SPfubNllbOUF+tM1trJ7nVwzX
	 3ThUSDttyXVqh1aVJYWynBra8CbTpM4T/37Xdd66dCtpfoKRzPWTohK/8HpAv4Jpcgy4c
	 mWnZ6l3SxvhLI5A0TaWEETOlY3ptVYYiKM+s8t6Kmq2zPeFlfYl5W+IVx5z57pKe2tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xl7Sc8KJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h6z22Tnq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51599606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51599606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xl7Sc8KJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h6z22Tnq
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA7JOA4029741
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:35:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cveZ06zMKutY1l624u+JeN
	6MwcH9gmkzih1DBskWkWM=; b=Xl7Sc8KJjAHQnEEUhGILRtTmMqspL9Tj9MD+B7
	cBG61CZSzofyzfCe3thlhD7DNxwqaA4zUxcs6JQh4Jax6m+GcgR1VCH0weifIq+Z
	qZ+VsFXxGIlCkssDOO+4YUQi8XtvRvMXdH1QlU4i7idOpjADJsdtOCCevU1kV15Z
	0N3TTrN2pSThul8OT5Qua/mRuQTkeThT7rs8tg67uNQFrBNeB1z8MCIg4/3sloNl
	h7pH6vPCyhK2QXDl0yHCnVZ/P72HOkzCBlCJ2evrQ3bh8h77VYShKyQRhPIwY/NL
	cJVULApstKJbgU+ew/UKzYzpsDr169hKbirKTttBqUSGYIXA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0993k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:35:47 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5602c9d9e1aso7905761cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330946; x=1797935746; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cveZ06zMKutY1l624u+JeN6MwcH9gmkzih1DBskWkWM=;
        b=h6z22TnqhNmQxfmr8XFce5ygNbcwRXGkcrudnwotalru3czyXiSN0l0xmEM1LrNbmf
         HqNREKsGN9ZKuYalWCsjTEkzscP5maWH8CwKP6SCDq+0uL1GEHyUwYfsaJl0u0T9nXen
         GM6tfHGJMCP/mXqsf/wDJxvyO4oT8WbfczKY0xU79Nrgp+SO7mx9d8Czggz+BvQ9CADv
         1nqAeyaEamG/I01omHVCjbmwE2AgNYl6WfFEAK5jXe+FaQoKsjmOz2WX7f22jWDz8ITY
         e2wC1CRw4wlR9GC3aT4LC/V/y+iLkFobdxlSdQX8yobHAdGZsrobLDiQCoWKAKY2EieK
         z/jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330946; x=1797935746;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cveZ06zMKutY1l624u+JeN6MwcH9gmkzih1DBskWkWM=;
        b=x7fxJdLFyhYEMmKRZJ5spKjFUaK0vQkMqQLIxj7iGpMxLhhvl1HqpC9InJVXCeh4Nl
         HNDNCzN7vx9/X6OIYQ2n79Kb4Bv01pIddvHCiBq6m2AfDIyTQuKwVkzS4JhiEwuwujDP
         hxjzIMCY6z70DRoQIR+yn5aWj1XTkTwxKtViaOyL4Hi2XFyTTjyTngxh/MxidhCBA4SJ
         RsOOsNqptEEf6QlvdaPEIyEijtrqft8m/u5byTF9qzNKLdZj//Lrr2/Ey3Hw/9T/mjWf
         pQLfodXqu3pWN8J4dySUka/YM598jn+W2RKD96ubVRv9vWp15ZSfQuBLSVnL0yBdzAI+
         gOCw==
X-Forwarded-Encrypted: i=1; AL+hErEKOSMrQXcmxGfuYWUZDkyQfHyB1l0EdrFfoaOheq56tOPHr3Ict/WIVQYHODPvSfKrN4xWyGyxkbaW@vger.kernel.org
X-Gm-Message-State: APuU4Z9zjuXfvLgyAiNgKLdwMokOliH0B4ziHUNl4pqdMu5qaQSeX15i
	F1vMrVGSDLQa7WGrTZNcupruQHFXMAw+3unIZS/am97N63qPK8bSvf/gLLKavL++ggq/iVtB7Ko
	iF1jz9DQPAVKxdNSohU/jszJkpQbaZLeUvGQf0GKBF0VNju5L2lEqJ1Ej1IfBiur0
X-Gm-Gg: AZFdTZcW26Hf/3GVyAw3fTrviyfqBi1mtpgZ81cicahkBAw8JJsOZLfYZZfwRHRVqlI
	xmPPMpJW96XvdyEm74QXwRlr5m/5VcUFUl9XbIzCjSc5L4cYLwvXNvotr7Qz+nJ2UQmSfMD8K/W
	d9MyiUYXLJw+7Uplvt5d3KCV0NCsyYYf1Hs2lrlq/t8rnL18wGGIwKFaBK9nqn+T58msi4I2jN2
	lIW5vCgkZ6zagf3NnuxX4ABzv5+1vpR0van3zHDv8IjXBH83W7+yGGg21KsGh9vf/nHu/knolR6
	UWBy4GTVQnT1YwjEY6DPdSh0v30nuhzYjeq1CRRi2zxapKGR/zkkU5mjWadtYQFHDJIWn1wXeb2
	Leaz1dtyNbBczkaQuldAM+LxiEt7aqKyjGaUuIC+aDmNoJE5KZuTXM+vtiFhhEovb/CE85oGXza
	8DiJdIAgek2Pk5UI35Aw3ewnVI
X-Received: by 2002:a05:622a:1a92:b0:535:a5f9:7526 with SMTP id d75a77b69052e-55eab5ee937mr156823871cf.69.1797330946617;
        Tue, 15 Dec 2026 02:35:46 -0800 (PST)
X-Received: by 2002:a05:622a:1a92:b0:535:a5f9:7526 with SMTP id d75a77b69052e-55eab5ee937mr156823671cf.69.1797330946180;
        Tue, 15 Dec 2026 02:35:46 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm36378215e9.6.2026.12.15.02.35.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 02:35:45 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: linux-kernel@vger.kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
        devicetree@vger.kernel.org, linux-mips@vger.kernel.org,
        Paul Burton <paulburton@kernel.org>,
        =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 0/2] MIPS: malta: Fix ASCII display DT node
Date: Tue, 15 Dec 2026 11:35:41 +0100
Message-ID: <20261215103543.26650-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX5Jq6r+j87z21
 xMxQzs7zTGIc8KK1eOCg+KU2CyuC9nkfxx9MuoMouuz6VO8kP9rPRl4SIyoHsxBgcs/P/lmvsyz
 v+LCmMh85Qb/K0jMC4/87m+HbTW20Ua6A8HUbgPIUY3059O5nzmS3zXq0QwY2quMOzxV+0c/WZO
 Dg6lAA0kDCywQ4GwOnJQzCggHmR3eay4ux9oG0ebR0rUylmiSx/6Bx4sVPRdr64ApE7HU3tlZwn
 zjHV/DhJLmAyCe7kTM9+H5b3K0m4TBLVWgbNKzFO4WEJKZVz0CVJgUh3DSwjRzPvPBFkuLKvVvZ
 wJHeBhSEhJfT5Q+9TizJMq9q3pPzXuaD+MbHkVGs+db8DzpC4MlXgC+rwAye5OJDWExKgJMj7Q6
 EryQGCpJ6G36fEKLOeO8hjyh/vqKwtTzuW5BTJacaYPmuqNBhZjhzYx2hzcwwllxUjVm3p6QoHk
 kPr654L3Ji8weGK1LtQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b211803 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=4YCkohsBulLpWIZ8G3kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX2VyqWML5Jzy7
 SBd+IM+3G/3HZp7tj8NbdL/Wjysf+V8R92ENGgyjqUNDiE31/yCJRuXjvx8OLO64TPJQV7vlirp
 6kFkXvvlqEKWf4fUpBZfwX4V/osjxTM=
X-Proofpoint-ORIG-GUID: LK6p1_4c-Q9lCkYQoWSm_max1FpTi8O7
X-Proofpoint-GUID: LK6p1_4c-Q9lCkYQoWSm_max1FpTi8O7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1011 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042

Hi,

The Malta DTS probes the img-ascii-lcd driver with offset
0x410, which is the ASCIIWORD register. The driver writes
character i at offset + i * 8, so the first character went
to ASCIIWORD (shown in hex) and characters 1-7 to ASCIIPOS0-6,
shifted one position left.  ASCIIPOS7 was never written.

Patch 1 sets the offset to 0x418 (ASCIIPOS0), as the display
code removed by commit 0b0037490f37 did (Malta User's Manual
MD00048, section 4.1.5). Bug present since v5.0.

Patch 2 drops the unit address of the node, which has no 'reg'
property, to silence the dtc unit_address_vs_reg warning.

Regards,

Phil.

Philippe Mathieu-Daudé (2):
  MIPS: malta: Fix LCD register offset
  MIPS: malta: Rename ASCII display node to 'display'

 arch/mips/boot/dts/mti/malta.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

-- 
2.55.0

