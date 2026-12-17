Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496067;
	b=s7m+B0P9hZ6Y4rvxVcmGaMa73sUOEAKft4BVyydPIX0LY1VOSkk58NODx4Q+7NhXhVqp
	 r0e4fDa/bSTjdBMj6aoyW/z3LOmlFIwUd6o6HIoHWFJxQOVFTSFp6O6ZsjrwMj1nAWxoq
	 ntZJ57CoI+/15J5FA9gpgdJm2QZJlRNOzc1jVRQM1n8fmX5ABSzlyrQYYQLc7iau7X0Ff
	 Tjz7wsjvscj634ga20aYX35wHvfg23kB6Qc3XtYT1VCS38pwnudfFgLlnw58gAU0PSbru
	 +ryU4kjCBKzmz393bYW8+g7aQzcOwCAWsWV7KfrdzmEAyzvk7X4/coXVviLqZ0y0seQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496067;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
	b=nXGAiwLJb4DoOes5pWwmC1SuQFQB2n8WI2UyUb0zpvE3iKvPU7hv3dpPMAYxQe5lIM6F
	 HyBH1Z8b6qraCKKz3E+xvd6Mh2GKjGgbSYtNlIgSgbIR5UBQyl0sOoMHvFEmlTfk7kT8h
	 Ul7jtdq+yyQvRl0OLcB8Qc9sYElmz3tC6LANkEpPnOnWIJCcIFy3vOGO7E9rMCzv9wTpZ
	 UaZM5lO1cFR+VXwq5vIqhzvNcuGdgCo+AR9El4qXAAPgJOXILx5NiP+C9wav0TtEAuQeI
	 H5SxqGMj5oFGHlzuJWTNxAp+XneGv1VeQvVnl8lW4HKzfRGAXaWBn8fj3wcnuvFHBAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E+3alr2W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F09fxWVE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD68B606A32D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD68B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E+3alr2W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F09fxWVE
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7ble44127309
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:27:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=; b=E+3alr2WCdmhkAjb
	w6Y9e50g0pmHkZmDPwlNir5iqKhl/lqStAnXocXNAwbPqTXRdMCYGG/yvnz6VSoj
	38tekBqne5k0VdPJ79kmnpGEDOW2dVD30K/zxkuCN2sFgzKic715FLJl2KcHlc8+
	ThO3a0kTM8bJxDvBAB0LtssFKoVXGBEcn6JAh1+CZVz763uRi7Eib4KbFOasMDPu
	PXJMqtPw0nLn1ScTymrLLBZQy0x7V+4xdgKgiaN0W1xVle/tLfwTlSQntsEl7G5y
	JzKlGe3LRUsI3UcuHy2hzcunrJRN5Gy86r+fN4LN/ga3lbbsVw1gm2EqYm0/hS0J
	fY6e0g==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2r7f2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:27:45 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e263eb939aso737362b3a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:27:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797496065; x=1798100865; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
        b=F09fxWVEiXiqvQzB0vfQKNBUVHizV/+EIGtXcSEi+oJg0rN1eq1j4BRmWaSIKWnWz2
         8iAnDkXtarnt6JYi5az/jLvFCi6aiOnfyOtljRGYwV146HWUCI7KLNM+HS8bq4PHsjjh
         kNjKNPTMG09rFVHu/IZPBROW7YIRFttSezXE+kzV1yieGjtVENlp9LW+vb+2Jdi4WyeA
         bJw4awqP7ec7EL+8sIefiWGW94mz8M8wvNPYeYuu/q9hijU8/9k94ndl/bVOI0V9twMK
         Y8Ebf65Z6N2jZkPY+zQJ18aD/Bwft30pthhCMJgHyNJhFAUBJjQn7WbJjaiwAZd+sK71
         Z5OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496065; x=1798100865;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
        b=QdWDcGjKuz2EO9yAJZKf1zwryuVxU95ACqyQ07Cz7Vv9Gz6N6aOiy0j0ZejgDpj1Se
         RC/SRA7YqhUjq6HUzGwaj00bJW+s4WB/zgskUtQJyAOQ/dURMgNj5OsFyNlTpS84pKC+
         d0lFW1MYPgOVK69ArUqdYdiu6ulpTFrR4Xv3/jymR1Gm0Z4azc+waIAemU9OiiTNAbNe
         mNTnpZPQGQUeIQz/mlvU+OJLdGXzudbFCOOyBG2RGU/SDrKyoAxutiHdRJSOGM2qlb8t
         tBehLPw4T+QbYVehaequCTwK59QfnIZCozSjxAF5MgYGAyebwThtjLkI1AHq7fdjcFVd
         uDZQ==
X-Gm-Message-State: AB4q+uFg0TOHN43oSVF745VGdX8mDL/kSnWrxJE9yuLn1D1a/pHg+KJ+
	FAcQU/C9ffKlS7LwtWvviAmw1OOgvHR9WnwOUFsWBf14/7tXOTK5mh5ysb6G8bPOf7u+NIP5Bby
	ce4l/ERVEJEUwcZMI2uDXsl3+gX9Ye9adsDY44dO3ovlM1BIIbr+Yvhhdn2tVI3vt
X-Gm-Gg: AZFdTZeQv7vbZoov7oDZX0lpJNqOn/UwU99kkyicVnbCDpP3qUuWkO20QiKtGlBirFH
	FrRwWwKfArUCRG+lSwW26gWAlyG6lVoDw5Aks1p+6734zsN/pUUBgiGZtf0JkRL+T9cdxFeY4mM
	6w/rPsA9huNyPfQlNSvEGKe9EUR3pOixSDKd1LvQ0xNcLC2Mjg/E56va+kfR1xQcAKi+3nqB39H
	hOrrm5eodGVHNgl6+HYdUhkqSKeW2eVvgpGfjU1JtqcUt88JZdpk8qYAwNsNA3arVJFmwCrqOIY
	cub+/TwAlyPnEoYLaU6GVwifu4REK+cr5momBmahZwx0xG4wirAvgLugFrRzA/tmaUSJo4dFs2o
	JSBe6VGTWIv5uAo6Nq5yCDqGaB/7gDynT4hWILJ+bE+7RzQsDUkBPSvCglSLgXD7ufFGMKA3Jon
	kWX9BVNm6c4KGzVOE6
X-Received: by 2002:a05:6a00:8d4:b0:8a0:3ed7:939f with SMTP id d2e1a72fcca58-8f211bddd5cmr820093b3a.30.1797496064676;
        Thu, 17 Dec 2026 00:27:44 -0800 (PST)
X-Received: by 2002:a05:6a00:8d4:b0:8a0:3ed7:939f with SMTP id d2e1a72fcca58-8f211bddd5cmr820074b3a.30.1797496064200;
        Thu, 17 Dec 2026 00:27:44 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm7529100b3a.22.2026.12.17.00.27.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:27:43 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:27:22 +0800
Subject: [PATCH v8 3/3] MAINTAINERS: add entry for Qualcomm EUI-48 MAC
 address nvmem layout driver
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
Message-Id: <20261217-nvmem-byte-mask-for-split-macaddr-v8-3-fe594aaa9653@oss.qualcomm.com>
References: <20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com>
In-Reply-To: <20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797496049; l=928;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=/+JvHM6Wl8EeXm8roM3gQ/YnlkfwDbKHSPCteerji04=;
 b=/dX85/q6PBwffJlQuFa9ly4YP4pecUT+uwS+2931w2SBujoLN3xiEYsQIjqrEbBoz6Tr2XFow
 avhVajYlPxyC3k0cu/kQKj5CjOK1kTVf/8vlFvD8Nay5Q3mHVlKPX7g
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-ORIG-GUID: T0Zwx9FWPFCxJgc2nmxvIHfsmavIeL5k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX58IKMJG/xk2a
 nVdo0+tJt55TxML8DNDVIgB6t6CflO8MkjzBBTKdlPeSsXZFJ6bDdz/QqMya5TLKmR5GH6llMdY
 dpfNIowcnlFeuO6UaCIQcqMSuVlCoBk=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b239d01 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=qCPC6I2CVHPiZw1uUvgA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfXyGXqcS+X0dgQ
 zHNZUojGfhSbeRHqI07DX/cTUAw39/7Q4f3mecgBhehZarRhM5cCV/ktkPUWOp2iIe42lyPj92q
 9dUAdyc/zBqNLAybXUDcOMMhRkMKxBFHbNnpfbyFAW8E8YUE16o/5pOymgivN/1SqSFpdeDPXfy
 qLU1TjDFx7S8WDZX1itF/R3wlG1D3EkO4XdgnoZImOLtrLVyBQEVj59AA9o7ppTON7gmyoh1+RL
 Krt63lvEaUq08ossSAWdyaJAcmVtcRZPKrHHU0Xix3CGSxoNGULGxoCx4TLN0o9J7Sn7LvbDU+f
 Pq6I7LIxJyBh/cioyKHfpTKzntlHs7I6570huKvlpXyGvFj92WnUZQxHNvlg5VzBiE2nBeoA0YV
 YC2pxY19HkwPyr4nimummgnEgIjl0eONCuP4H386cmHuipksFY2JnnNYO+E53SLZQMTwG/gZlI7
 tp+QVHwFZBPvvUWhvGg==
X-Proofpoint-GUID: T0Zwx9FWPFCxJgc2nmxvIHfsmavIeL5k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170033

Add a MAINTAINERS entry for the new Qualcomm EUI-48 address nvmem layout
driver and its DT binding.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index fe23913b1e43..f71b21a50762 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23041,6 +23041,12 @@ F:	Documentation/devicetree/bindings/net/qcom,ethqos.yaml
 F:	Documentation/devicetree/bindings/net/qcom,sa8255p-ethqos.yaml
 F:	drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
 
+QUALCOMM EUI-48 ADDRESS NVMEM LAYOUT DRIVER
+M:	Hongmei Xu <hongmei.xu@oss.qualcomm.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.yaml
+F:	drivers/nvmem/layouts/qcom-eui48-addr.c
+
 QUALCOMM FASTRPC DRIVER
 M:	Srinivas Kandagatla <srini@kernel.org>
 R:	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

-- 
2.34.1

