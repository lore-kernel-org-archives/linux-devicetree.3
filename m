Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711879;
	b=Y9TXZ0HZ7sNEMvGO+rp2MKscUUNIdY7d+1m433PJEx954dugDnD468PNXwDnClyX3HN6
	 7upCZWqEnebRb79a56mq5C8gvAqLjfE/iQu1vsa05hAYTc64rrzaLalRDD9wChOHdnp2q
	 0OPS+y1be0iI9IOperF3sOYw++ZKj4OzK/Vy0/xuclVu+sODDOWJoBEU8Fud5uLtikZ4V
	 tcju1/8BKSedhX+YgBBq2UFrDGY2uumMV/vt/i+H6wDERi8CXoOerwaI6cNZZP4+7Hnni
	 aTXJKwz0EIBTg5g83frzXF7E4tzTB/+T3rYCZjaYg8UiK8xiJ4M2DKmiqy8K2Wx7wwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711879;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qytoidfkvzNKvwA1KiXMk5d8xmEhujF0AVU6SZaeAoc=;
	b=IPtFwTgBgDKZg8E1WaquEyCusjj6y0hmQwpWagBSOWIyGcmW505QXZNbretAMQ5iysUJ
	 WKhAXTP9DsuHUx820aMYp4uAhp9GRu7izgjcyE5X5l/oN4HzOppfE9v2D2qNlhLiWEqpV
	 dhKG2ir4/ai8ge6f+Vjty8gtjo8lvDFC10nqizSIU04snKYP+uGJuVPw5/Ubj2fFIRlhf
	 hybF+c+yxypFyXP6GUUX6VhWMel8VZfLqEzaEwSbRkvIC0lzyc7t/cqkcsq8wS05wSz7g
	 WKBz3Z8sg4yz+hINfOfVF3vktJPtEDeINq1pZrUYfigzcaJ/nSzaAcy3MTYUG6oPmOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lHBg7BRr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RR5JEOwU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917D6606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 917D6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lHBg7BRr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RR5JEOwU
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VMaA3303067
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:11:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=qytoidfkvzNKvwA1KiXMk5
	d8xmEhujF0AVU6SZaeAoc=; b=lHBg7BRrZpzVb8F3wsCHA+7lwN7c7BPyl9UOuc
	Z0VhKWhUOtf2d2mMa/HlJF8KzuDVTIvrCht9AcVIZDs+flANULIEeyDKbYs4jyw2
	xVJd1CZvmvtGrSrFxt5yjjSyVDrQriGtgVF4nqWc93KHXUy3dWvKPcbPRhgaGExC
	YahUf0MdVIG5Tf2GypFOWGCWlhp3kRMd/sEO9sFsIt/yZbphI5xnzPa8gN6Wh6po
	8v/iSN22xEi2uz47Gt52JZNyGK2xiU0OSembDmjl1qzceFbDxMt4faCKrQ5mvBzl
	z3E7RFVoBEbhN/8zaTTzN96SH5MrKz77s3ioHoFXsntlx0MQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawn4yn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:11:17 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so5143955a12.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 02:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798711876; x=1799316676; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qytoidfkvzNKvwA1KiXMk5d8xmEhujF0AVU6SZaeAoc=;
        b=RR5JEOwUUetLTlprX36fUoN7IPq1MxPF0IebJocMi3/Ip7Vd3YBdDNxynsOCs7rSyu
         kMVund0hwnmzheN87PMhrRRRg4vyveVULbtRBcBxQLOYlUWdC5j0iUU2NqdFon6HAC/A
         iiGx7+rUQ9/mwto8jInOVYncGvRQpsz7HIELAEL630lCoagG59Z/PsmFI8rBhGrC8k7h
         AHXmfZ/WdsZXljNdKZdydxFeXAxjKrRIn+nu53UPnKynGw427Lcgt6OtaXBkU9uFOhct
         lJi0t6MVL/kXAZ3A8OinbYZ4TP92NV1ibHqQ9yynMDYPG8RQ5Z1ly67wC0PyZyG+tbOm
         GbbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798711876; x=1799316676;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qytoidfkvzNKvwA1KiXMk5d8xmEhujF0AVU6SZaeAoc=;
        b=QCI7Tj3j5sTQIQsg7IpjRVtIlL+YcEvPOC8k0lYR/r3t0RlVbc15MDIaYePcCon3UO
         evcBIkQMCPflXPCvHjk8k88nzOxSUogvcGgXxI/5pOKX/tS7gh1Vnw8Ew0xRn/jS2LQh
         FAox4RktF9zZF1vqI3jFoFcqL4M3vGRwY+OGRSseET+9oqeJz8N3yAQ+QiOVMetCjBOt
         a92XX5cHsfhnSMCXWZpe3fyVX6wzduV4eZw19u62P0/xGvXDynMxGc4gx6FZysOMORNi
         VuFPkWu8QWzJUNgKgY6hVoD/e8ucJ+S1IIF5Jpf7BbFjCvUmACrL49jccGZu5v1vX4td
         ChsA==
X-Forwarded-Encrypted: i=1; AL+hErH0NBrm0SjBytEFa5/l1ZSysCUvyfOWutUh73ZN9R2MsYxgKP55L5Efufey0NgdjJkxj2Hozr3+6VYZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFdvLs1G5sd6iE1G0nWTAKnF+kbsBFhRkWEyKQUMHJ6T7m5dVxL
	xTxqUV88koucEfUN5pTYkSmA3hSeLKMF0B9Kmdrj6OGzKYPyWCz+MGk/Y0tPQ9VK0kL3geELzOI
	Y1VgxF+TBg8Uh7+E7am/DhSrIR+VpqBP9TW+04fPfM0+mxPEkupt+RNWFiKrG29CO
X-Gm-Gg: AZFdTZcHRzwsJGOjJmaR5cHV8NmHAgjST/0CoYOMjJxz1E4q7ucdno8I7M+9RwmhxBT
	pxKakuqe6PIZ78ZxdJ4ScCpB7pC42eJawKeMPU5t7d4d9418O/n50xn02vo5nThoEL5EO4vc5La
	iHW9Dl8i5mVl/W3zoR1d0ExI/IODpln1u8eO/cKwwTMEmoRKtfE0Tx024Q024Im9O6rea0/Gk50
	VIXvB6SSzOpsmR1agw2doNrinNr5j1OmUAErm8mVV/VVVBE4cxIZRB7Ahto///9IBo/7KD8Ya8z
	EGhdwc7KMA18CahGvnlwrPuUAZPiM3EF6l8gUz41GNYvmviFpaYWo7AOK4YiUkXqOhEHbpCnwf9
	JncpwNO3Y/XliehldJR7bd1YJKANDQp99jVVxpfaF5ovFjNR/xsZ48dYe6qQQDWnhCulI/Db8QR
	Q/CVyrkPhT8wQ8aJue6WfF567ETwO5w3UahvIMSdU7LI58qCRjcv5hK2laHmPNo8ngO6DuFrtDq
	5MUSoU=
X-Received: by 2002:a05:6a20:3d1d:b0:42e:cbae:856c with SMTP id adf61e73a8af0-430dd51e47amr25164349637.32.1798711876428;
        Thu, 31 Dec 2026 02:11:16 -0800 (PST)
X-Received: by 2002:a05:6a20:3d1d:b0:42e:cbae:856c with SMTP id adf61e73a8af0-430dd51e47amr25164331637.32.1798711875912;
        Thu, 31 Dec 2026 02:11:15 -0800 (PST)
Received: from hu-pankpati-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0a998f2sm5416370a12.16.2026.12.31.02.11.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:11:15 -0800 (PST)
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Subject: [PATCH 0/2] pinctrl: qcom: Add gp_mn pin function for Seca TLMM
Date: Thu, 31 Dec 2026 15:39:12 +0530
Message-Id: <20261231-seca_gp_mn-v1-0-f180b71d9bf8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMgpNmsC/yXMQQqAIBBA0avErBNUqEVXiRC1qSbIxKkIortnt
 XyL/y9gTIQMTXFBwoOY1pChygL8ZMOIgvps0FLXSispGL01YzRLENL2FWrpVGUd5CAmHOj8Zm3
 3m3c3o9/eA9z3A/V4xhNuAAAA
X-Change-ID: 20261210-seca_gp_mn-0ad5e20b15ab
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798711872; l=858;
 i=pankaj.patil@oss.qualcomm.com; s=20251121; h=from:subject:message-id;
 bh=yuAT/S+VOlzvMVWNOC42pE8Pb4sd4QHJWUgRS4fsDig=;
 b=1DmFzfpLRTgf9iaBLCSZXq0ifkZHzutJK0MJv4wyAovOWm3g9vH9tjRl0UH8VNRL2VIacgtVI
 EVWG+SLRt2VDNQ7iMGnGQSNEtjm0ZnB4TnvNoX08/JbaGuOTytDRSry
X-Developer-Key: i=pankaj.patil@oss.qualcomm.com; a=ed25519;
 pk=pWpEq/tlX6TaKH1UQolvxjRD+Vdib/sEkb8bH8AL6gc=
X-Proofpoint-GUID: Od0sfZiq_ElNRoxWYTPeU42r-mucrhO0
X-Proofpoint-ORIG-GUID: Od0sfZiq_ElNRoxWYTPeU42r-mucrhO0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfXyAqtuc1/9GrL
 HA5yVJU0LIAlo8tezo8vEC4NWNlz9SBxxNmBBgOqJgWQNtTaDrO14AD0kt9/v2TeRHvHE/tkLuf
 poZlgP018sAt7A5q+KRIf4EKOwnj/w0=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b362a45 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=zYtkD4FSmprNS6VERUAA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfX4ZZvG3h9E82m
 fYERQ+W35xjhDipOt4+LlaxxzioLj/sK7RsOVRSjpBlbufHaoJzefA3PqDzLvlQGV3xGQkkTHPl
 dyr/A1BCzEoLoQqFyZ2Q7TsrcMxtZU8WcYErM8J2sybWpsBicUBBC5ld9QgorWWhVifX+9z9ncb
 jsj1MO9EFOy3uWU9PJFXyBkBYnuwteYr9FTCEO25bJZDZCTIPfOoEmd1Z4ZocFou4xTPwsNSOZc
 q9zhFgpyCDGeoJN5BW2VPkaZggPCsdf9yNCQd1zvsDoON4AXYV66vV4xOnWuPB5JK/PoOmj8Yxf
 MT9dgqiZnpRqYzEmM/vMh5wONVG5Oj3Izujpkiz7VTG6Hd8o8fWGTuGpzbcx9CV9e/BYTMVXVRi
 ilNwREUq94yIQ1QLd3jib2SasWxPAje3/67V3ic/l0LHlrm49EqL4IVgd7gZ5GJBb4RwuM6byIx
 h5E+fOSXb1mVq85C9KQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310040

The TLMM on Seca can route the GP M/N clock generator output to a GPIO
through one of the pin's alternate mux functions. Describe the function
so the clock output can be muxed

Add the gp_mn mux function to gpio35 and mux selector 2 of the Seca TLMM
pinctrl driver and bindings.

Signed-off-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
---
Pankaj Patil (2):
      dt-bindings: pinctrl: qcom: seca: add gp_mn function
      pinctrl: qcom: seca: Add gp_mn mux function

 Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml | 2 +-
 drivers/pinctrl/qcom/pinctrl-seca.c                           | 8 +++++++-
 2 files changed, 8 insertions(+), 2 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261210-seca_gp_mn-0ad5e20b15ab

Best regards,
--  
Pankaj Patil <pankaj.patil@oss.qualcomm.com>

