Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414395;
	b=sU+eowTcEXm/Tr3smtON1TexrDwr2+Rn1+KLiiOPFgYFkEygo6scaX/VSuoNupYn8an1
	 6eSS3ZjTiwBWxsrtq8vl/3aX9mJn3ZR2rskm9W7FIXw2z5keF1NzvmaDtyVzcS9Onl+Ay
	 apq++Hu2vDIs6CgRzxt0dUfwT/4s4Y3vFmQJ4PLjaDtIPpPOZaUcabB7VMapPbkiKE6dJ
	 x4wTolT/moVAXZa9YDqH1WJY0lT4//E8tyPbnRpjNcDEoXWr6/OhPidpMYOOwhGaGhVAB
	 OLrXQVEEs1kXsgxe+WSPo7IkkfH97iSNm1p/xhbR60Dbf/TM3zNWhcGuK0uRZMIZm0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414395;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kQEjM+UAWtpL3Bqmw7y8mgogKlGNKDGVkCGvCOW0LNk=;
	b=KB6H+W0jXNyVpxeSp3+M23w0bjGaAZAm83xkU7lQTc+02Kgi0F8rEepohUiUC8eZMS+h
	 XepeSvC3eZjyHzgp1GJNy+2PCi/zK/hQebcxqPEPx30E/d8U6WQ6T7UuXLRTukxdkDoMF
	 e+yYWXpysxmxjp3rzgKzfl7WlQxR7SzGdA+6T6vHx+s61Dwg5CUtB5zAZlpg/uDpC29rv
	 ElEp6sV6xa2WK2VYlacK6WynS16h17a/7pSvB2iq0k89PB+lz9EiEEH/IHW55aGVVCtF8
	 AABpHF7WSTFw0jL7Zpsxz0VDjLWmCnym6lKTW3xb8siJILMng7ZyoM+WjRuoGhCITHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BpwuMyzT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yn5nSxTb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC0F606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC0F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BpwuMyzT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yn5nSxTb
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B97V3805348
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:46:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kQEjM+UAWtpL3Bqmw7y8mgog
	KlGNKDGVkCGvCOW0LNk=; b=BpwuMyzTogogfFR/BoORhUl9bcHphZPdZqjsRwRp
	67qJUl4pxZBRPWKb/1Zn2xXD4cZGZf8jnWZD7H1VgIOzGrVsVeykpEgY5FbyxnZ4
	ilyUHniFUivndhSMolI0xLwKHm9+0/1Loq67FHWCG3SoXJD2Ex+jApMMW+S4f2HV
	sf5smY0uLinE0deHeGWz2sTuB3lwGnjiy3J1Da8kvofIY3ezXjJfDO8z3qQvc903
	zGsbeZDwpazZrNbT2UvtWsVF+ZPtRKZYk/ltoKjNzUaaXsQNfbSmSqtVg1umVhgI
	cQ/4JHuhccZmkDfDKcuWQPqa8gGUTATRz/5xqtPyW3MYEg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1w2t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:46:33 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so2957543eec.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414392; x=1798019192; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kQEjM+UAWtpL3Bqmw7y8mgogKlGNKDGVkCGvCOW0LNk=;
        b=Yn5nSxTbha5lZZQm04hTNdUxSlEtTE7AkHS34iJZ7qCQ+xSG+5ClHQJgIrJs6qkRfk
         1eHGwL8tZKTB4Rya7J/Pfdsnu8OMnt+dAMkUHF43cuDYeHS2QInkMVSev9P1WcLdo1dA
         UIVrYSntqV9XVYZmcQAABNIyM8w5NUNyvlSxw2oAbwP+a2M8BtVgZKKVcYXd4szjSVs4
         AqYaeaLfNeFUXY635qSIootnF64bxOl1PsH5bhf9rhly6MnmR34eMKzI8ktxNaqp1JPZ
         vD9FHJ7FVmJ5Hsr95xy+UUnWZWkNgYu6wh1Aed8H1aU4saGzzGtUvTVCGoR4pnVK2pXO
         xt9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414392; x=1798019192;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kQEjM+UAWtpL3Bqmw7y8mgogKlGNKDGVkCGvCOW0LNk=;
        b=2hIklT+znYsBLLNG/pC0fIhfMTg12sNLfrpvOD5/iOz01jLutoVLd0pwtiteaq1kkQ
         gFC6310mHUVQx5FD7sh/+GnFsjM7oTXYwiGpc08M/2cE4wfCJndqxtYhLPgER1jELXMq
         OmWBFuPlSxLC4qRiLkL+rGlleJHYQoUi+ZI9IxFzxnOveCTmRaSfX//6R2N9MI9Hgv2z
         vNsBEz9V07dMV53kTnbLwnLM9Op90jJzSqjKgVSKNKq5ZAfh+QsKDivQQ8s6YvC/bCOd
         ITtIMpmQV1FS/5AbHllyWmPiqW5FgKAZTFe/K4+RWWoDP5w4zrH7G0CADrjTX3r8oNkF
         3qig==
X-Forwarded-Encrypted: i=1; AL+hErFUPqzQJ4MhZcmUp6V/MH8dHnyRQx3PFti+aBFE4GHG/qVvQzPwaQ4nAIeLerAaUOfXZ81fD8SJOWw9@vger.kernel.org
X-Gm-Message-State: AB4q+uFmX2HgLvZaBQoDwVw9RqwJ8bhuERhUP3TKLXzw6zpqZffupqxX
	mT0nOfY1naqSYXngzuf3us/OR0NQsabG4SsGu/mgKZdoeYQOwA9FQqAT48NNY5HsCK5WTuE31Xe
	ASGMUQ3VGMdPngP3/SOIIdNRypVBSyZ7IvG5jIfVRnKeh1fnp7Usur0DkEez+OEGA
X-Gm-Gg: AZFdTZdTC5FSKs+x0GzEm3r64rqgeRebtfQFGfwHw/PAp110yJBo1Qob5TUvOXLR/Hi
	29yLEhEEy3c3ngRYUw1cVhzqI1aJ6UTs3a+CIYBjlphAckJZU4vsJZpBeocm/+JpDz/SK5BUzSD
	MUkhU+Wpba/hXddEB1xBGF/KACt86a4cHik1G2wUjnPWXgrPkWjOBrdiJf8Z4hxDP6FCgHZtkZm
	7GUOsZhGNv3xrWH7cyl36ySfYotP5YGqKNybw3GHYixe9YgBUFDrLru0D3dDhQLphSlBzEuFva6
	eSPignVFJ+kAyoC463h//pMzO9hLaQDdjPP9GkJhrTAl/q78UW0mJxQInUDzWJjuK3+20CIAQbW
	IqR50Dx2CWYDXbIcwb0MvI9LdtjLo2Jdb1FEWFGqUX9MpE/HNwxK23RuUt8RzRS6Bh2bVGZ0MKe
	cAmPQ4VrDCRfzIgKwUlZ261oL+Ew==
X-Received: by 2002:a05:693c:3946:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a575faf7amr2175280eec.5.1797414392310;
        Wed, 16 Dec 2026 01:46:32 -0800 (PST)
X-Received: by 2002:a05:693c:3946:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a575faf7amr2175239eec.5.1797414391589;
        Wed, 16 Dec 2026 01:46:31 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm12612452eec.8.2026.12.16.01.46.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:46:31 -0800 (PST)
Date: Wed, 16 Dec 2026 17:46:25 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for
 "AD" SKUs
Message-ID: <ayJd8SiM5PAphygc@QCOM-aGQu4IUr3Y>
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
 <4091a7f9-e01f-4160-809d-06b39b5018f7@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4091a7f9-e01f-4160-809d-06b39b5018f7@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b225df9 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=rKi9Iee3dQRUCa_ArbUA:9 a=CjuIK1q_8ugA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: uusfbbmy0DSF271mk0k9CLg0tkzo2vpt
X-Proofpoint-GUID: uusfbbmy0DSF271mk0k9CLg0tkzo2vpt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX5biBj3Y32vRk
 arOtc7M7/B7wfEhm3pDBVFQhuZAPyLX1CdgGFrxVEdpKeGO3fv7aJwqxPyqVHQqgUMO9/tLW0QY
 rKOJrizouZ30hoM4aRQT1DhLlnhQ37Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfXydbKMtwbMFJh
 DSQCkW25KoQALD7jqJWrVXVnodqFHP3sQhF1M/pN1c5lzLnIXX74lYdz9jZJ203/z/RWlUtgf9d
 W4vwhkmwkZR8mJLB8Ta8d74OK7g3UCAeVVJ7opB5+ywqVxlw26kv1sA/ZsCC/DwG0F1UV6vqHCe
 ceO3nm/rnMYDfNStma7EUSuQOF/AhNcVdpfNOes4Sy3mJuM390oi2GZVeDKORsbHWG2+7kYEB7t
 ytYPVNqtQlgat9BSi+aJFeRwm1fLtGVTR+9/BWUC9ZLxO2OKYEeKPryXT6IqT8tLknfbZ6gx/me
 jl4FXKbEvE06VEwNGFD0JJm8z/tBR2MehbtYPaRNCbyXpUFgasoxAVwQbJHHqrHO5pVrbvHfs/R
 4hXxkdmDB3l8675PXlbahBWjhbGL+fIisQNwzl05TtQ0eS4AkXrCGgj0p2yrNXDtvxPCaJWEe0t
 1Mmo94MMGwK33mqqkcg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038

On Fri, Dec 11, 2026 at 12:48:18PM +0100, Konrad Dybcio wrote:
> On 12/11/26 8:43 AM, Shawn Guo wrote:
> > Nord lite SKUs, with code "AD" such as QAM8797P-AD and IQ10800MD-AD,
> > have NSP2/3 fused off. Booting them with the full feature DTB results
> > in crashes when the kernel tries to bring up the fused-off remoteprocs
> > and the NSP2/3 CoreSight nodes.
> 
> Is there a QFPROM fuse we can read and deduce the state?

We do not want to deduce the state in kernel, do we?  Kernel should boot
with a DTB that describes the SoC correctly.

Shawn
