Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421847;
	b=1p/a6q4lJZbqum5yWIWGL/UJ8mZ93IVpbCfM+rnB8EEOHBeV/MucKBV/sQEX4WgeOe7Z
	 Uusw+9x71FpwoABT9O5Z/dtrruARuIGb+npffTRfDJzWP/HWsF2nq0mpHGsyHv+tpsOp9
	 eGW/tpCPxd4FqQNZaD/tYn4qPcLbqjnHb9JA81OoMzQhXUHypDAJO6hzCrOLmdvUFYEek
	 IKRPqQlhjtcm9bhp6kfJfmxDOMS8obCJZ3jGws/7BZghmdmf5uPiQ0jXFSS1QgbUzlySq
	 Gpgp6MAXPqru8iH1nQKYr/DSQyG6IRJnPkSvoFwr+s5sqDOA1LbjoKM5juADLWxln6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5kGBOGJh8Lu+79cshD07WqahBquiv7ZZ5u667sIfkGc=;
	b=rdw1T996oSfVcBZUMkEXuGmNm2d9dtDSUw203TRyfeq4LvcQgCv/Y5wgWzlKwAfydJpp
	 St4NfMLDNtHBtnjcXpwoClvO9JqCmMDedURap1kgPeFozh6DYdpcQ12RUBQXugtmNYTd+
	 jFh9WAE3CC6qXfq6EgkgQXURxNkFT5pBJM44YuziPmev+kQmlwusUZOt1RBrrT0c8ztT6
	 zuN9dFI90PGvnTfeAVomp3ggUIMSS6uPOkRmiM4Qruai8x999jUo4H0kaNCcyQpp0Lli1
	 leWI//JgTfNqcB0wWWCMo3/ufxHxKuDBszkYPd8hqeYUB6qlbM3uMuTBNHDBsHPLWQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EbSO/Ycp";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q4i1zeMq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA5E606A326
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA5E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EbSO/Ycp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q4i1zeMq
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb7x82935566
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:50:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5kGBOGJh8Lu+79cshD07WqahBquiv7ZZ5u667sIfkGc=; b=EbSO/YcpsdxIEIWv
	kFPz5GKZjVTvucGGv+MG8cg94a4WSc+Y/Ek72+21IW4zwgMt2wxTyExAbETdHZ2S
	msOnoMfs7VuIdUF22XfMhxi0sPCppfWsUxIG1UXiKvg5FHY+PHthAOPvHqWeIpDD
	MnIkVgQ86crVPQND/lbo7Kr3FOgdIt7zWWp0OuKXX0ss0qIfhQHciBKWgX7xbcPq
	JXK02FVN88DNK8BW3Nulw8xHHPg7IF+6AfX7uM4fmd2Fh3WR5suXVTxpL4LZtWma
	lbGV1M/DouogGNkU3FctQ1K0Bj4kS731/TXhPoZe9UGLSKYa35HeDh33ml7jDGaG
	r+AL8g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46gq1v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:50:46 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53657d237ddso4101771cf.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421846; x=1798026646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5kGBOGJh8Lu+79cshD07WqahBquiv7ZZ5u667sIfkGc=;
        b=Q4i1zeMqhRYy+Kei4ncBIwu3iT1MIAYtb2YrXmL7t6Rm0dK8LcsIS+Ef1QFwcN8lYO
         TzixlQCTmy58bAv9ML1grG2Vm0Til2qVoarKPkIJli4Y0zYjlo6EHbELvJ42Z5wFdx2E
         X7ZqVOAriEXfW82voDKPqBThO1uBsNJFmw09LgTarBrMrecQ8+ar2BPd3xU1qS+KBF2z
         v7RfFoeKFsvJSSQ3L7mNXeMZl5OLCWWWUoofZyMTczyJIZznjlTLEhG6N1ER5NU3z76M
         FIcRRYSWgk6+Brr329jRmf9SqTZrecFQUHwDOb2mp696TNnBfjcDjLSlta6D7Vyxt4Q5
         4Q7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421846; x=1798026646;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kGBOGJh8Lu+79cshD07WqahBquiv7ZZ5u667sIfkGc=;
        b=QfbPEBraUsR4TX2AQ0VnSbCTnZcteNYCS0KMuXwL2fL4lHoXfKLh8xcy0hZJ1LNpSt
         xDbaqjjIHiBL3agwvrJlfWlrbzBx0zaFWyYxzGKECWZBNOnJrNWjUQdkOHOZXCzoSNPe
         zcMC92M5GD1gI26fa7RWYtsQF1TrTYKaFBpL+m4wXLwyLsrUhhTwIcjCGlsHZk/yK6+S
         LgNinSrJ3ZhVbaA66LO7aY+oeRwx695y8aLzsHW6Xh2TSYZOwI00IRzAq7cDt+alDeaC
         VGpkRaKVhGPl095A94xM/+RhTB+QA3erZly0uF4u4qKw/vMvxxuMkKZKXYs4KCSvERBa
         uTow==
X-Forwarded-Encrypted: i=1; AL+hErFqbSLuMUS/ToqkIrrpn/o0hufEG2bimNWoLgvH/re4FhjCvC73Rs6mAUsj5fB34sX9XwwUwjVx7ItL@vger.kernel.org
X-Gm-Message-State: AB4q+uHzLsHsDn/ohJz/EQS00jn4EerBbQrMvxeGtgWw6ImNzMScuSAy
	wGFgOV30L+MSn8TES/5AmXnf3tEjhlmip6A/NPSVuRdHMAd4xZp4TShxTNYXOQGooKlVxay2A9h
	T586zBJPKmitbDnXDyTAT9tHNRLpubTjC+TzFi/5GU5nOIbS32hEngGxTlWxoKIhD
X-Gm-Gg: AZFdTZcZGDvfJiz2PEb+ptZCu3olBm9eRUKCEGxYp8kKdP6Uqi2ltxtwzbX25zIzFdl
	ZLG6koRYPFBGHdtajq07AvE/8rdu/PGaXreNuDb4fLwYhpDLw/lbnkgTMWQ1F4heu+gnQ5Zaav0
	WZp8chKZPaowGF3B3yuXRN2YQH9o4j3OTw2KhBIqunLbj1Ut7tguqmsAP3Crx0YF/qMUZdi+ky+
	Ud1GAp4E8V0HPJ6jXU/+Kq7iCSMPiHc37Bj75CdWf11baIHj5LIdFvmRqYKHoKYl860MyAqMUTr
	uQfPlz8Xf0eSAb4jSgD47BTBCHzQfoQy3QtuPOAPCOR2vuv9QsUX5AHdBn5aydoNhj0r3Jd4zbU
	eCWsWH9wUV0goJhBFPaYUolIc9wIltghDdTHO/ARb23QOY7cJ4EcIuapxkrGBd4OckG0REwFY6L
	TDCPlw2A==
X-Received: by 2002:a05:622a:e342:20b0:55e:d23e:834f with SMTP id d75a77b69052e-5603dd00175mr40964981cf.4.1797421845443;
        Wed, 16 Dec 2026 03:50:45 -0800 (PST)
X-Received: by 2002:a05:622a:e342:20b0:55e:d23e:834f with SMTP id d75a77b69052e-5603dd00175mr40964651cf.4.1797421844850;
        Wed, 16 Dec 2026 03:50:44 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf159sm69439366b.59.2026.12.16.03.50.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:50:44 -0800 (PST)
Message-ID: <973f5dd0-e301-4a30-88bd-d5d899d8d90d@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:50:42 +0100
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
Subject: Re: [PATCH v2 6/7] arm64: dts: qcom: ideacentre-mini: Set the VA
 macro DMIC sample rate
To: jens.glathe@oldschoolsolutions.biz,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-6-83980f537640@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-6-83980f537640@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b227b16 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gxl3bz0cAAAA:8 a=EUspDBNiAAAA:8 a=sdqFdvtblmxrANMWvGgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-GUID: ABVuNiUwFsxKo0YvznrRQ7_xDaYFb5W_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXyxu92yhQwagc
 CC2jrrgXK7vQRI6b6FwbMrJsBPi8EyNOKOL47ZfQtGu5nm363nnFcPgcVoVuXJbOLQejJPYvpOk
 ioF260VL3hpXG1BGmusXzpU1r3N3w10=
X-Proofpoint-ORIG-GUID: ABVuNiUwFsxKo0YvznrRQ7_xDaYFb5W_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX2YRQ0kcc/QKy
 /xKMWSGTXCMGDawYMLskUBYn88ZzPhMsdE/ZRu9MIrlcgRJ96ZAWZrpWd08visUY6zjEOL0/dZ0
 fboQ7Gj0J970HyB8SnjGyPHsNUt26IL8myH9n0SllTsH1cRpX1q8EjArIL7F2PKlxg+r21P3sGd
 8tLoF0bpiC9ruWKav5RA8bBzfXfrOIEWG8AY5qxPwxbikT9hsxrcOCNMatsHtII+lbDvpqrIv9K
 WKQD1fQKMPziJ13nGEEZsp9U7c7zOdaSnlkrG+WBwj109/8YU4rd5bQ1SYWMuQYpgw+sFILA3l6
 L0VYgOSmCARiJWShd+KXknOxIdow9+QXzPXDXyfYyGM58hjPxDvBML6cD6KKqZduOHZsJqsHZti
 hCoY9BOmQxDmJIQd0KlgwRZ7JFB9Q9HyiVA/5u4y2CaLdfc+8GFGxSmeXgOBCIfg3VOMAqwDc5X
 imNrqjPIYEBgajWj/2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160047

On 12/16/26 12:23 PM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> Set qcom,dmic-sample-rate on the LPASS VA macro. This chassis has no
> onboard DMICs, but the macro still provides the fsgen clock to tx_macro
> and rx_macro.
> 
> Tested on an IdeaCentre Mini 01Q8X10, Purwa (X1-26-100).
> 
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
