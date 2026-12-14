Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238658;
	b=eAJeCMVkt4BVxxBfpggoN0nCnu8SARCs4aIS1d1uZuEAss9OT6+Pr7ZecFdINafSSxN/
	 VJhaZZBEJ+PlnhL16/QrO5xhMl9A+vi8X0bHxn1KS6SspsJQ5y+3vufsHrF4T+//KDw0n
	 GNczsVhumc4giwKrSyCdnn1vpx6TeEsXQr7xIcDR+zfdgol01wqke0t0LZpDjhzs7ekax
	 DV2RV0GQ8Ul7u2PHHInca2IROffyub5GNTsovndQ9eUrVfP+UL76UuV2sM2G1FRDIzQrq
	 Fi8E0UKxhecttCmClaxKyjstAqnTAEhqlkwae4LFAhD9esUMbgujYWBeaoc2mGTeybA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0fEMVzKtnnYjStf+sQoMQWaZeJjz4M/BnIRmFFXDdms=;
	b=2oMC9wP+OuDeC7jRrS7AXl2zf1WpIwwLuehpdKqb40z9G/U26l5hDySJ0lSrNbz40kcK
	 JN+yMd6qUTwepE6Un303fvVnyBBpRecH4CZpmRogV/YZ1Bm33c8g/Wg01F0vGr+xjHt0q
	 AHMKRsREqeLrdUqpNPjaF60TbAp3AtqeIiQiiJo1vJx+SKtjyNN6Uw8u2ZNkgHiDlzBYj
	 V1yikql7Fi8I71Vq3GYSD/nlGBhTpBH8I+K4j8SYMYwmU+0wC2I6r2+zjVvbsZjuyuUhE
	 HtUrDvH0l8fsSqwl9qSr28vgNZZ+xFpuD9hLx8mpiql17Rmd17egi/s80rTq/so65XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y5BQj32h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eq7Jy73X;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B68606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44B68606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y5BQj32h;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eq7Jy73X
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V9g43408981
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:57:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0fEMVzKtnnYjStf+sQoMQWaZeJjz4M/BnIRmFFXDdms=; b=Y5BQj32hROWn8sto
	gxOZ3zbQ0Cm/KsX09WAFVyDk+bwhsO2KuMEXYCVyvEqqFoCc2I5TMrPvS9VbpmBx
	TRHdU1iIxeJRNqpHIB7gfaJxnTbzal8+hXhFsDIUDvZUL33o/EyAawrUWcHyBJSZ
	e1TWMx6Zl65HR9cYi8+1gmCAkTOZbH+WEHWfKE0p/82CqB24tSF07MZY91tUnAG7
	NJ+iIZ+8lR/rCpFEuSy45dfqypR5MCA5I2s3DASfX0DY4Mn2U8sjWiXxGeqgRgH9
	se+J0hgE3kKbWCckkE/eCvzP/r/Gzd/SAkjqze9XsqFduvps/e6Xf9sszq+XV6aq
	Y9ZukA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqw5pr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:57:37 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53635fe2335so5412851cf.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797238656; x=1797843456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0fEMVzKtnnYjStf+sQoMQWaZeJjz4M/BnIRmFFXDdms=;
        b=Eq7Jy73X7MiI45TG3HAHjaT+L+R2Ub4CeRy4Cwcd+L1iWz4is3cxo0yJ488qsND54v
         k/hsKsWWavgLcn/BBlKY/SX/Glk04Z+EK8Ofgq8AHAUoNZHe7/zM3WVUa+PZG6/P9IxG
         IUNKc1nKRxvok7gvwJFEz1nWm6q2stxjzNxQN9xc6+nLIjJXItZZzd2z9r2KlaWRy4B7
         5kDhHicf1JjTWJ/cFROp+Nrr0OH2VVX+bPqo0biaE2gZ09cIUSxHR/QW2lXZruyll4oI
         jciWJzHtoirnj9w6QHwIiGC0N417QWb+31fZZDzPK0aFWFE4uLlBgtPplDTHUDqi/Em/
         0dEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238656; x=1797843456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0fEMVzKtnnYjStf+sQoMQWaZeJjz4M/BnIRmFFXDdms=;
        b=NoQm+OaYYMUfDLYSL7jKbDQo2btvXpb6D+geTH+4pcjPhzL5pycx0wY2vWGrV/4EGh
         KQZXVbpPCMxB6d9g4m5nAf75gyN9fLwFgVaUBdOdSq5xyFzHyr4Ld37BOyTWLOnjRyFW
         Uoz/FPCEtaGwJbfLXIxwfSBZZ9puVPY4g+9TWn9SGhsney91H6xfJ3HwHckLxZRNvTw+
         Zc0sZ/lMnfwp8G5WBs47G5EkUXi2JvD1QctP3aVlEcwh5qv+FAHH1gXkwFCIJ/EW/x8q
         kkAWvPYMEQ8MEJJH93otdYdjy6nDiRcBTkWxp+Rf5LIyt+p5kOS9mKhWb1NRAy9LbBUw
         hXag==
X-Forwarded-Encrypted: i=1; AL+hErHaV06jCuwj41Jz1efHxKyL+NlABV/iZOSYSPEObHD8Flci+QekQz/CMT58N6TLbCOm+AAqbzPxbIc1@vger.kernel.org
X-Gm-Message-State: APuU4Z/7PpD2rzw7MTUyoeClnkHAV7pDBAmf3Un7AtUVinH61pLOlSXy
	vrgsCBlzMb8nZoLYU44DumlqoIPLUKC8Detimp58F+A9Uu/HuLWtRyHIbxHzTBb8QylkUpqIYqu
	cDiQdxfqsQxI4ez1Z3S+Kaz9RqJnjjwYjfT08rWFRBLfODmu8m+l3bjvcm5Ven9Mn
X-Gm-Gg: AZFdTZdAWEQeVlR3QV3aGTUy5EBpErU9F38BZ0J9lq6PfOPcSJvq+PAKpAPTlKEazbz
	lhIUZLF+XroOLTNqH9iWZNHtVnch0j2oE3MQ/VIjRM2WigUtImPkii5jCfZJfzbSOZaqD6DrDaO
	BLFRoFpD4yIctuTJXPgpJSsXqz1grplwHAEeAFea/lqucceNd3JdUKdNmLU2KreLTmfywyv9+mG
	FAHmQl7iJ0QZWgsBo9lo/9HQxPExFUufApQruWqW+KssU6QQoccvivXRcLY+B+8dxWBqXYjEL1d
	Xsm3llSu54W7qACBxF03Dwl82rzezhcjReYkLFkQEWb4nblzfTx7I+M0Nf869HmiZ7V9QlkibEE
	I8R9WHIs5QRQcd6zuZROHo6KTaEa9h3TZabG1r2WUlPcdB/mYuYKivvVyv2j8qKtqdAHXkF4=
X-Received: by 2002:ac8:670d:0:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-55eac9b1a59mr111354661cf.0.1797238656427;
        Mon, 14 Dec 2026 00:57:36 -0800 (PST)
X-Received: by 2002:ac8:670d:0:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-55eac9b1a59mr111354291cf.0.1797238655926;
        Mon, 14 Dec 2026 00:57:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f6csm152514366b.26.2026.12.14.00.57.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 00:57:35 -0800 (PST)
Message-ID: <8f00e355-65c2-4b37-b054-2ebb9b568342@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 09:57:32 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-oneplus: Align battery design
 values with BQ27411 OTP
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261213-oneplus-battery-energy-v1-1-bf04c78ccf78@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-oneplus-battery-energy-v1-1-bf04c78ccf78@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: KNAOXlFIFs-GQuj_ocMAjyIT4HYk8eLQ
X-Proofpoint-ORIG-GUID: KNAOXlFIFs-GQuj_ocMAjyIT4HYk8eLQ
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1faf81 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=2bIBg2SvnGtnxbQ5LwAA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfXwBb6F4MdXNLE
 wLMe/U1virN/6c9UpQpqGd50KwcIDOwNuN3s0q5joC75OCZi5cE3jg4jFCxChUDNVfrm0amXOMT
 Cza4cyEpdyfDjRMvM/U3TY2+mXiFkKs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX/f6EMwx9LEY8
 GohnAKP5CHP4gSynsNbX7tDarEpg6mV9Dqa2HnOXR4CQWfHGZTyTgAPDP0DEexyPfJDZUciDCa0
 8nfD2Rkd6gEmzLZwwU17z8acGOkh08ul+d+NAmp4UvZ7T8y5Nj9pIfqpHiWUKoRmpMR3CLb3etY
 FkJEed20fZoSK/QtKO+Rou+VtED77LLFPHlBx9WBTS4ZZyIu/X2DLT03DDr0xDCHR8uWIzks7kp
 49s7VEFwp8NXpLDsOj7ElW5wM6nhiBWp9A5af0t36lEgrtcC38G0hYg8ylwmYEPz9gMiPDvSH5P
 8lSLnJD7cBynMEZL3lTp34zowMvWRU/L/D6/X3I1+sJ0mqEq1DpeZq8k57T3uPERC+ngKN/I0uE
 j2r8fBktFH1l1+7Gz04724FGuqXmoU0esj1H+NhXNpIERcFeXCj/lSV1DJ581ZRWGxUUfCpdZg2
 gcV0yfs78CLxp/TLQ4A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140035

On 12/13/26 9:33 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The TI bq27411 fuel gauge driver expects both
> charge-full-design-microamp-hours and energy-full-design-microwatt-hours
> on the monitored simple-battery node, warning on boot when design energy
> is missing and otherwise reprogramming the RAM-backed data memory
> (Class 82 Block 0) and soft-resetting the gauge whenever DT values
> differ from the chip's factory OTP configuration.
> 
> Dumping BQ27411 Data Memory Class 82 Block 0 (DeviceType 0x0421,
> CHEM_ID 0x3859) over I2C on both devices shows the factory-calibrated
> OTP values:
> - OnePlus 6 (enchilada):  3240 mAh, 12474 mWh (3.85 V), 3200 mV terminate
> - OnePlus 6T (fajita):    3640 mAh, 14014 mWh (3.85 V), 3200 mV terminate
> 
> Add energy-full-design-microwatt-hours and align
> charge-full-design-microamp-hours and voltage-min-design-microvolt with
> the fuel gauge's factory OTP values so bq27xxx_battery_settings()
> validates cleanly without warning or overwriting the gauge RAM.
> 
> Fixes: 12dfb002ca01 ("arm64: dts: qcom: sdm845-oneplus-*: add fuel gauge")
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
