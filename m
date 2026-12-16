Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417539;
	b=Z9LM+7CCOYqkZkHNLeBzS8JkBFJab7UUNy+QaYwH2yOO7L3UF0v/Z9uU/gFwa7bkI2p7
	 e/FLeQeC7n8WLEruQ/kT0ncOqxEzmLwZw3NRtZrQhn5ehlr2kbL+rFA2GygBEIpotD7uL
	 /p5v3MVA9zmeg65EU+4mT2s04MjAZuCvqt7Nr/Yf2n5BqVEibc2HesrSSjX8CMWCcxhZn
	 nHmL0C0Kokqs7Hkc33VT60vYpwqzxN6wRF1miB9Tkegb7GdT+EZTtNesm70amgcOlBd1B
	 HDygRqRwzzLvagmf4i0UTKa43jMjrYB2mS7BLaZvA7pPKbxPT8zFYPKBBoSB4aO6MhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417539;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=716Y7Ue1MzTAej0t3kXohFpUNSCvUYwg54WncpAN9W4=;
	b=Ra19npV0TNGUX4X7hePNkSMfmzcEvcz0FTv+iKK04xPKwRweBxnw9nguW+U/vy2uU6h8
	 6gq+xAn5/ZONkUGnp6rjnuAzmbzxcESPMByphJPy0CIhWxOaOfZP9C2ZGG5x7k69A5sgw
	 CRJNqyhe5pa4Ueup87KjVm5QyErknwnqRkf7KeICax9NnnY8hKPx/fWz3jenpArA2mbWt
	 +E/7UUdirvO0Y1rNZPacIchEpCtZd2EG9TokBSSjfXFJiTRnZ9u3LQREfJsF79joIqdz6
	 XKybDYkLMTjMAv43cIZVnSpuPzmVaWdtSOji/Khsss8GfwNj80V/tn99NrxCxwtKbhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ImK6qEsP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UTFTXM/6";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7836D606A68B
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7836D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ImK6qEsP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UTFTXM/6
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qIEi009249
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:38:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	716Y7Ue1MzTAej0t3kXohFpUNSCvUYwg54WncpAN9W4=; b=ImK6qEsPOfkReB27
	LgqTS1BeD4hPUiDtu31SKf8v1nIFW40Jy7IT+3BZYR3pSIEw6Q6PeAsL4Dd6k2b2
	DUsDGtblvraxDj+72YnLw0SXYLnIlT4PXuKzM/HDbcNtOqRnM/7MEGXcGVpw7eN7
	SeoJL5bdMyLDiXZSeobFL8+K6BGNYoFEP++o4noDvpYiAyVOVPesv2C8SO16UBh8
	GNWXLId1dmqPe0t+63cDhor9lVN/VOFA0+eETVC2CBcg7BM3kVlGbiOQyR7icANv
	YMfB/MOJiG2CzQroVX7NreDQfeQfXjz1Fi3u7UfUU0i4hwaF+sxD2yvvC3vjY01w
	613O9A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0g80r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:38:57 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-530cd3dff25so2709651cf.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 02:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797417537; x=1798022337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=716Y7Ue1MzTAej0t3kXohFpUNSCvUYwg54WncpAN9W4=;
        b=UTFTXM/68TYZfy8M52rRsO1Yx8xWJFY0UF2W+TBbS1/USAquJgygdxccIaenOnsVoH
         3lltmy63NiXmaWTRmVtaQQvwfzrty/ECQDTMilkzSK+RN2aIIGgXlsTjsidV94/LUwRA
         zpsS6tDz4szrf0kvHrHSPg3nPcudLhNdQpUM5ICwONoD9HhLHbK3zl6Qgul27wdkdIHS
         9JugHC9Kzalmo8+2DgHkRZNZNX8vBti+yDaKNVFPIQOiXcR8/DT88TQ07H/EFZ9C3jvk
         dFNEebAhjn5TPMo0VV1Q8WPR6il3zWBkaS1GsqZxM4SYZAn99BfoDb56kQegwVqRDxRi
         JIjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417537; x=1798022337;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=716Y7Ue1MzTAej0t3kXohFpUNSCvUYwg54WncpAN9W4=;
        b=OtbQosqexkv9qT2jdYmj87di5CyUT5C9CFt+CDFy+5KXBIGqnx7fXO9ecCKxjnN+dV
         CEPBi1rCLB/wRYSMIaLLGfk+Rvyim5NlD11xyNgXVMHrM+LGTvvYT4+bv+3diRbwebW8
         IWSLMj1QsVDKP9/XP7CnRj+tQKyb5LVrYnyMOBiCoRctTH2v5idxjxQsUsEeznh7XM9l
         MmdGnt+a3oNMNtobFo9PConRyvoW9z/Z4jXhEvWxPo39yEbYriur3+trL2HnXewj8SiU
         iFPyMSl7zbsQ9H48IxYjX5IluHuwtOMoz7H+O4AvP3WynHLPN/QENR//OhTML+Obpn0C
         9pEw==
X-Forwarded-Encrypted: i=1; AL+hErEb18w2jvNXg+c8Tu5A3fERUhSJHTOaO0PpwEWtnSfYhSxUnFAQPvOSt2Z+QIKvaQaq7zSpEKI8CWfn@vger.kernel.org
X-Gm-Message-State: AB4q+uHPk9wwxebNqU65qDuykq3x9al0kRaSTF9NooJ5h7obdF0JQpI2
	o31t1PINaYtk2VzPaXAuTHDbOAvyJC4/KXemoF9p59ZenMNZLdt5cXE0cZd8t9aSrrdEJwlKK+6
	GkzSiRpL4u+GvqROdzzxQigYLiLTnnDMIP+EDSq906i6pQ1RncmMaX3oiRCskjFqZ
X-Gm-Gg: AZFdTZdAM4+b68wAnA+1Zd9Kr925p1kPyq+nqeIV36JGAdL5ffS7TETeUh7CzoAMDDS
	VwOIbi2dUnauannup8Ip/d02qKpHLt2LTYr5aJGCGeehOdj0pqW+NRm7Jz4egmdD23SNZwbpPVB
	ve3HHy9SoeZGhHG4TGfQsrETEUVNJ5Ll/PzXZc4esnerpQTi+Q6AoF6mB53UsAqFCFdehsju7V3
	7hSp1fpbgvd7ek53m815quukhVESkzfTnP7HSVqaALLgl1tM47VW7udZ2Nzo62+UHywPUSj6vDf
	AeMbPZ6hLIyTNW8aaiHWZTqnl7oPPKAHGbTCuggqIzimTuiWTiZJe2PakEt7w7oU0y7r/DrVUtU
	aUIYBV//MHb7Tk7GzGUUCKjTOhGIKPs4WmhGGHGBqbykJ7qsSdsJWLb+dKOckggDB8iAOAtMDVZ
	kDh1l8kA==
X-Received: by 2002:a05:622a:8595:b0:560:25fb:d98a with SMTP id d75a77b69052e-5603dcf0b77mr43369441cf.2.1797417536502;
        Wed, 16 Dec 2026 02:38:56 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:560:25fb:d98a with SMTP id d75a77b69052e-5603dcf0b77mr43369271cf.2.1797417536127;
        Wed, 16 Dec 2026 02:38:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cad1e1sm67350466b.5.2026.12.16.02.38.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:38:55 -0800 (PST)
Message-ID: <77f7311b-3b88-445f-b682-db457c0ad088@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:38:53 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: msm8937: add interconnect nodes and
 wire consumers
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261215-msm8937-interconnect-v2-1-42faed6566be@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-msm8937-interconnect-v2-1-42faed6566be@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: I59WwmRD51pDCQ6G5vbvsYxp-d4Wm5eD
X-Proofpoint-GUID: I59WwmRD51pDCQ6G5vbvsYxp-d4Wm5eD
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b226a41 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=tYIdm_N-uYlyOThF76cA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX2TwIcEh3OuyD
 Fqpq/sIP3xXsz3ISMqa+T9KFkyt67PFne9QBeGt5seXSsmsf8RgvbsicdZ+sKeeMeSY/oKSUF94
 cDzrCHrfwlsNaYZC8lEmJa8zSLlcGnM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX2nvwwdzz5Je2
 /VtascBx1Do1u96xHpvjFVpR+YL4QeNzXBQth3ZGMJfXIUPc408wAsOSXrWlagrcAvsFS54fyZk
 nc+EOk9J4I8MpNLQw51I61aVGQGBv9KVVpzbruX3BOVPQbZbB2IIv+s5GN99mjESsjO22TUSAfm
 JcbrTDoeR7K7AyTsSABlsQ23Q1hd0C0RTKYTJa0Z6agzr4fJKXuhvdYmtUoassfCLrtEOknzamw
 QbsO960kJCIItNu9WOLju2BVNV/JbANYKQWbussKA6TcNdEZfEkSUfBANFzyY76a+1GLenaM8gp
 4JHJ3w3jDWb5C46e8VZSCt9Jw6a6u8z3p1HdX6DazF6vVyvMVjtCQsa5vaSCvS1Vmev8H0HMbOH
 Fvqkabn4w4yjzI2Dz70M2YGcaossOJolRXnMzbHY+n26o0V+JS3YvF1P3AQJU864NXRjaYig7pZ
 daH+ZVeTJzYh2pr3I+w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160042

On 12/15/26 11:10 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add the MSM8937 BIMC, PCNOC, and SNOC (including snoc_mm) interconnect
> provider nodes with #interconnect-cells = <2> and RPM tag support, and
> wire the interconnect paths for CPU0-7, MDSS, GPU, SDHC1/2, and the
> BLSP1/2 UART, I2C, and SPI controllers.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

Good, let's also wire up cpu and gpu votes (opp-XXX-kBps) as
sashiko points out

Konrad
