Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596618;
	b=tIn54EsBIno59feXXttA5NHiyb1CPyJkhXgfoEu/aD3HTRcqUaNPnGaferSAj117vvSE
	 bsrBFJxldZUCmDAsgp3RQOvNvL0Ok4hN0uI0qWYizXVviUUV1akMj0092YbkqvZCCzi4s
	 vKUL5yR2nKlZvO18JDnvdxEvtMszuMy1DeRuiX88WSruwMN3vCKeAgEb9QI1j8tz9mjX2
	 rDq82+vxzbFYJARr2YXj+RXWAiMFOuVlB4NkGtDzKOMoRXog+TqSpcjYg0aDE2U4A9SwU
	 SVPkLWjrw8rkQtfholFm8GWYVWAh4mnobvMkIDt35jqOpRW21RzEZYG40pYLl+jb2eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596618;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=;
	b=mNpvE260v2FXgG2vyfXuvTZJSbikU/jA/erAKkm9FY5Rc/3nQ/6nablyAfELtyQdK99r
	 yjlOdVSaL0e9TlzxovDAhv2DGn/ddG9TV6vzji10j1QF2WeaKvHLDLNCbYt/cKqVAXDEe
	 sWYbCxt/3j7zObFPX3/Zsdm67w/tI9ZQVUE6gLhqmwH9UbgOcxPmMsqu9l8uGQNT2ue6A
	 UEF7pLrREE26tIgirmNcU/KpWU01O2xk8shWqn7EmSI3DqF95ns3URXlyDK8zXU+It5qV
	 2uauDCSFFwufNFe/FEpk1NOQtH4wN9fEEX7fy39H1Qr87HQUfvX+at2JMRVjYupuA0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CS6tn1nu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRyUwuwT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0BF606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C0BF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CS6tn1nu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRyUwuwT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg2G53795590
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:23:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=; b=CS6tn1nuLrYoeyyk
	oVpnduEHt9PLLimlBYmOgo39MxY8OJ0Z1YyjqzYbS16cAwK2UuwIWhkAUjX6ysmQ
	U6YbzPFz+jxyoxkSqS2BaAROtgZH5zMa8FPcWC8IYg9njYM50M/a+hEeVSJLXNep
	uXtzQakhaWLDKuaiA2GIVcqvfdgNATPlzlRfn4LjmbM4dmeeviDIiYQNYSB48CIr
	CA+Ez8GswQQEgVqck6DjNmcWWF01NrKIeLqbHYZNzEWcOd8AH7dmFdCyomB9zbXH
	VfcZ1wcJzS4a65pebxj4vTiozvgbQhSkKj2euoamY0NDtLUKLyx2AWmIJYQgJffr
	kVE2Eg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm3147b8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:23:37 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92438876ce2so4018476d6.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797596616; x=1798201416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=;
        b=KRyUwuwTd1KsI9PIlpC9EusEC7b6blEjhAL392jr3zHVUZrh0he4lBH2Xv18Yj59aG
         6HPdwndgBa5PWwwYUYuzsocgQ5pnBaoaldKiNnG9oe6Onj9nicosu7XOThVlkIugv9Tk
         fr5qAjy/B4se4nHetzHIYclys5sa6V0tm7N/eGqBO/8g9II2DU8P2MhydwWD2K83/oqQ
         7SgsCxhkYgnpawcnuB3i/oW+NlCsnKfUMgL3W3a87HEOoQA3yrj/2ZaWDiC2uRUC0dQ9
         a4/6zM9pX+wtMSWe/2iXqaElK8sy5RJaBxj3rF9SlrBRVO3mhQogm9FU8kL+hlgwuxmw
         ApMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596616; x=1798201416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=;
        b=qc9efyX9b82U9OI7a1dAb2ODRlg7b4XvNYDzUOw7CYTLFEay9KKnE1JKFqHAJ2X69R
         IUhrfgTOKmfTMmN568bWp0EI9/fyA67mU1acoKwJOqZbSsB2MQH0xu3t9MYZlCEZVkuF
         P6SA5ZdZwO0X7L2aZDmiia2ZqReOq3yJmZ5pfbUdCgKi+X7MqDKsuCmZxmkTCImMF8dl
         t78aiX+VIFkKS6f2rN7VyWVNv7q9EQRcneM6t4F8vLAvN7JRsvDutWIFi2Ckg2gPUSUY
         9nzTw414j/6TT0rHZxysol0tG96TWlldeScznyE6Iw+PeHkvXk72cnI9IPdTIUSs5D5Y
         k3jA==
X-Forwarded-Encrypted: i=1; AL+hErHmNUVOR07TJB+ra+iIuFz8RgJpeVyDK/llgwA55xLAw3t/jKgFDYNiAWWBy0Malj6qzcsuDZtcZ1LJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHR+mXOIGMhZBipWV+Q+YSqJijgiubjigFEdhV0AufdeIZw+39C
	ochm3KKBnZ1HBkmdSNTJlmrT35r3COplmMS75DcA1WAqxpL2HwknZwAPWqX2tvAGV7hfl87CkJz
	uD6XYekvjviIKjAPdiXCFjsVv9eJ+pDwDRVTrJNiau4yfbOqOCAtrbdUi4AYcBCts
X-Gm-Gg: AZFdTZcicfbisx+iQQXn6mBSxc572TSickN16lfCVlr4o1rg8FyHv8FPnkdryAk2cLE
	UujvKvOYX2GLtxHeE5YybbtWeXyGIuP/TFg69VtQFKh3ch+SJAcvwnnfEs+ILY5R1p3ccSAPvIp
	8lwHkuTUb0Tbphw1wPd3NQkTGc+tOHw3wnn8cpNpHtAq0fNPLEgvQOE5Uj0niLAodaTMQ42/sVS
	AM2dX706J8U3zKzKk5xxVtOdNOCP61bv+bWJSREX2uE1VmpfRAvjnGpZJFpI8tNyKBiF6MSaKzQ
	+U9pzNSeuWMKdxC0REnR0oOoXo32HtBZDHsctbeNFU7pBWLdKBBjL8TS9B+7E7b4hr/rD0/+yM4
	B8SCuLFY00x+y/I+zZ8SbkrhDcJJNB3XuklkjL24TGdG1ho7OZcOpUXVWJBVIqP10CSDbWlcoNz
	iuu5I5tQ==
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr858639685a.2.1797596616582;
        Fri, 18 Dec 2026 04:23:36 -0800 (PST)
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr858633585a.2.1797596616044;
        Fri, 18 Dec 2026 04:23:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e93546sm257995866b.26.2026.12.18.04.23.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:23:35 -0800 (PST)
Message-ID: <e90a7ff2-ca28-473d-b31d-b29a217b1b28@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:23:32 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 8/9] arm64: dts: qcom: shikra: Add OPE node
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261106-camss-isp-ope-v14-0-49c426cd2715@oss.qualcomm.com>
 <20261106-camss-isp-ope-v14-8-49c426cd2715@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-camss-isp-ope-v14-8-49c426cd2715@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX4114+uDH7a40
 tyVWGnpdk3LFWuxnwiiMM2T2TEzNnpbeC835UOjUW0OYD5ws14p72oa1tTrAmd01GlaFEWfeq5k
 /InrXfEwpugUAAzcuShkeFvAYU8yWyQ=
X-Proofpoint-GUID: LKUoLj79yA98S63bZJrcuh-hijt91YxB
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b2525c9 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=S8kDzppMmWJMqCPq1XIA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXwXLdTPXzD70g
 a3+1iJzwOX0n4QlUQrX62JMvgIexNDCHgAOGCfEI2C0KeXVP+rf64fOrvNtUMLpr8qRiB6yKtOD
 XmDo+5TAnkdRioY5/Qs+ElsN9JXg/Zdg7wEyvfVjJ8lKE2glE2ptmgyISXuUeZMDD1b/KuGNBYE
 RI257/XVOPQBPkvf3NJy5G4Q2m5Si3peGtQyJscXEODJ/yDJPmYfHHQ0olF8iiAaspAbQXId8Fz
 WnUNcmwwlSaSJ0EXzelyyp0CaRFQlWUKanljMspVJGCzOu3Si8h/PTVYbNFgL1KXgKHlLqsWmL0
 xIg+7E9XXa8vpCXRjh4iytE2cJ1RwN8nfTR2V7qdMkL73ZmI5MIWeBsdCioFR04oWjtaiEKgQK+
 uODH6rOn/qtdfCF2xXDcM/gKbWBw2UfEtgg998fUocLzlfDJ8RzsuwB05tva0yriuUQB7bvVFKA
 L5//QYzxShuhwgf34bg==
X-Proofpoint-ORIG-GUID: LKUoLj79yA98S63bZJrcuh-hijt91YxB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180049

On 11/6/26 2:55 PM, Loic Poulain wrote:
> From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> 
> Add the Offline Processing Engine (OPE) device tree node for Shikra.
> The node describes the six register regions (cdm, top, qos, pipeline,
> bus_read, bus_write), clocks, interrupt, interconnects, IOMMU mappings,
> and OPP table.

[...]


> +			iommus = <&apps_smmu 0x600 0x0>,

This is the CDM stream

> +				 <&apps_smmu 0x620 0x0>,

This one is for OPE reads

> +				 <&apps_smmu 0x640 0x0>;

And this one is for OPE writes

And downstream limits the IOVA for OPE, TFE and CDM to

base=0x7400000 sz=0xd8c00000

do we need some sort of a limitation mechanism like iris is
now fighting for?

Konrad
