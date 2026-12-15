Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325904;
	b=IGBVo7WCxE4vucW4JMSWZ6lh3PwgZNbmZANyH4SpH6GDt71I7ehNludDk+32sFpehL+r
	 FheISrMvAmeWSf/yFq5E9zb2n/X3yc710OU0cXkVWLvVX1ECkFAG+UxTV9aam9XFII4zF
	 BROilzds15Z6az9BufiSwNBuD4T+EQQGRmpm4j83EjkKMISTMWHnJA8/Ulic7b4dBuviF
	 kqsV1QZtfrabinwtM3/6wetbQxWfSVzlLIKcSfg4BAexClAv3WfRDxY2uxX82Rsvw8P8L
	 ybDmK0fq93zT6FaalU+i15p2C+c4AuSFCToUFUeMfnKnFwhaKDx1F/tyoxag92QyaPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sZbC/pw9ovc4Xs73NFAUqwoPrs2strMPLTyHj3Tcthc=;
	b=PXbaQpfgJEZbalUXVYi+yjo2hpJQI+5zSBnmbYk0I6kaA31osatz+jt3fc98fyhselnB
	 SCXoNbKf2/aGskBWNQOZs7VBy4/aIIq2yTHaEYh+x5QaoOHGEO0CSsSoyjxLWKUczNigd
	 r8HxPWVZMrFMSwqixxu5EEqQnNO/me10otYSB+fEM/7ArM+hN2oQ/YNHvkYaK2hwNegwi
	 rXhyxIi5foN4Bf40Kx+Ow+jnYkzGRfVRDL67p3+pq+RAJXZz/4pDQpl0aCQ8jT74Q+cKK
	 LVZEm8hB3t14udWRG7wEE/kg0tsf7I6a7GvLjT4DK7CS56Jy7I0S5WdG8tQaljIrrGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pK0mlYSO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eb4beonH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECD2606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ECD2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pK0mlYSO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eb4beonH
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8kTsw4125708
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:11:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sZbC/pw9ovc4Xs73NFAUqwoPrs2strMPLTyHj3Tcthc=; b=pK0mlYSOAPOwljh+
	PxHgtJGQ3SdmYG1H7g66ISAo7DznufKWlk4ulhPs8dkdLviK/CdspmB4sMOpS5hk
	EbNUSuFGMWcctUziABfyj2LLSOq+IenbcFsZzqHg6CwmO7glKKvOTv/hglNDj0M0
	aQLcdlB3M4XYXQPt/vUaBtO/pQPzEqTQ98FBxxtFHwIlLJmU8j+jEi9Zn6UOZzN7
	fovjPlItUUgCdUMQmBE7JAJ+ODlTjAknIARMKr0FpOE/KDvN84HnAHZ4iDEJQAHX
	N2+todaVTuGWipP+Y0PV+vdTyahT8hyw+/wgOzflSVPbFc4mbxn1S9+vtMdJyBoN
	gUJ19g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1tu6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:11:43 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53657d237ddso1267381cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797325902; x=1797930702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sZbC/pw9ovc4Xs73NFAUqwoPrs2strMPLTyHj3Tcthc=;
        b=eb4beonH8rrMwEHd66oDr0t6vbZkHGNR8hmqxdqSWpG/C8pcABUa04rn6d2HE1jVd5
         bM/bR7Ly56Og+vHfrE2OrgHeykvIF0xQ7WugkoFaMuB1dK+gNIl2hdnFZP0vsvfuG75d
         cBA1cQWhVIoaSmKNON3ow5+iuoQGO+wBkyCpXIC/S/q0irpPkvc+52RvWHsmf+egXM4j
         XqL0qIZXjRL5WSbZH0EkjfX/NTU4rjdp0y84qkWyqGRHl1Uap1CGNexcov7vEPDlv+iw
         4LQFT3uqnZXZu7XAvPjjZpcDG/ykawlsR77tqhjqohnZdZa3Tb1AiSjfr2ciIyy3VhNF
         FpPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325902; x=1797930702;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZbC/pw9ovc4Xs73NFAUqwoPrs2strMPLTyHj3Tcthc=;
        b=wNoQADHNIqtML2D0IbBi9XI7f+CN6amyr/4Xd466sO8XNhbfJFco/EcIV/EUfNR7rb
         PRmGF7r3xNHefDzwOGQZEkfqRg2zajAvpSQvr8rQv2EZXYkiQRys2BqZwiwoibFw6azw
         REQGMBgvYLAlqEqbZbf1t0pi2a5m0iTG9L6hh98Orx3Q2TRZiuWpmS7vOmwEVJog5Oij
         ogLCwJTn2Ndn2IP/HOVWCr2OBT3vfZcY/aufoRNoKmPRd4K4JXfG48Rp7+iBW5NhsugR
         5ZTDVUZSNoxHW1e7COrI5adN6jHmP7DgXQsL18O+NS7dQo+7k35lmMyura82l/WjRxya
         xk0g==
X-Gm-Message-State: APuU4Z+UxDYlo+Ifu0v8k+LkelNUYI3Quoq7kqN+TBxtX7tUYwsyauKe
	CsoF1WX77UXRCFoJxa1sFf9OuKgo/bETjPxEzZ9pU1KCVwnLcmDliAx2FcW594fWUT7JwpHtX2E
	j3OBBUrYRI8AWVC88E4Y03rd6/o7+nsdAzjI7ZdjTQb3AJ6R/ScVTcFcdGG7nIIxE
X-Gm-Gg: AZFdTZfp6/cqQ/6a8JgtIKgDj0rj++ENQsIrA1Q8gemqucOr92ctCaR3B91XwKSJV1t
	y7BH3j0bxUCRzvqdQXEt9JrZ5dmLvuysyRYyhJyWLszU0y7x47aq2tjHx3iv6z+qSfDcCHQFART
	RF475OtFvlUl9Oo0QllcQcVAwo/9Sg9xQWxkRI9J/yhL2DjN3MLgX83xdII6Bdnbaii6PiDlt06
	0u+hV2uFOTMbuY5VB390ySi6CZZwGipcN1XVasNA1rhQP9VEz0Txhi28cPnAtnBfPEiMMfYKRa5
	BPdukibBc4ejDBSfRVjJNxRjXCF54lxSo69z9pAzGQCIWR6BywGuMzQWD/ncwAw3xJsPtVU7UvP
	+YPJyc48TjiGO49fgw8Mn8YksjBZ93QLos3ROcv4LZ9XVAfLR5QsgfLia9bQNZDAtEm/spv4=
X-Received: by 2002:ac8:44da:0:b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-560301b6f5bmr25450361cf.2.1797325902183;
        Tue, 15 Dec 2026 01:11:42 -0800 (PST)
X-Received: by 2002:ac8:44da:0:b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-560301b6f5bmr25450041cf.2.1797325901534;
        Tue, 15 Dec 2026 01:11:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8005cb5d7sm493871a12.0.2026.12.15.01.11.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:11:40 -0800 (PST)
Message-ID: <95e5ed9f-e28f-4621-8dd2-375342e67616@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:11:37 +0100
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
Subject: Re: [PATCH v8 6/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm)
 support
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org,
        dri-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
        Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
References: <20261215042726.73674-1-rofikcoga@gmail.com>
 <20261215042726.73674-7-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215042726.73674-7-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b21044f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=eIDo9fWw65TlsUhpDnQA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: sLj5DF9Fccxa6ifE3LMZanwW0SVbIWlD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX7yb42bpqqbyB
 zlKDqT9X8pgK+XtYeCOa/MhtWyWH6ZyQlSJfCbEmQKy3N/YW5MXML4906EBWtEvwxswDQt/zyvJ
 S8sSsh8sEsZ8vPV5l4gVfF9Y67skepnEttiQebeCgiEPtgjDDSJuTpSFEmdnS4dO5F49nduC/SE
 RXB1URqUEaGek/2bLv3wiDq3jS4HRO5WZXfPbePws3ia1NZkZJ9C+hGHCkarbsN25foNuh2D950
 yD03bb1L+gKXD5PKto7pvfxJA3Q8k7d3NPlYXaG/5rMaac+CEgFaSMSf7jMo/rr0TWStErTw6/s
 eoKTzMNowAufYfbZl4xyKc9jQV2sMyKlz70KWgXSntyCO6cf9pn6LRSpN+rCbMhf+HEawQl1SbZ
 6egsVj8PQ+1MSkGJNCRpfTThW7GyqylgpsFN6zzvF/c3aYdkk1/33B2wb10exCDTjVyh6v4R4/u
 iBCfdbPEzg1sMlBcOnw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfXz9cgpwFuV4ut
 9TR3A5VqmYYaAkwSk74NDHQDXY91t6FjKvxpQU4bhpRQvD2+YzJ6YoCLOWMaXRJR5CTKfSjGSCf
 LJVaaF3zdgj8kS/IW9dETE5N1ydOXR0=
X-Proofpoint-ORIG-GUID: sLj5DF9Fccxa6ifE3LMZanwW0SVbIWlD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150036

On 12/15/26 5:27 AM, Abdur Rofik wrote:
> Add device tree for the LG V60 ThinQ 5G (timelm), an SM8250-based
> smartphone released in 2020.

[...]


> +		framebuffer@9c000000 {
> +			compatible = "simple-framebuffer";
> +			reg = <0x0 0x9c000000 0x0 (1080 * 2460 * 4)>;

Use memory-region instead of 'reg' (you'll need to drop the unit
address too)

[...]


> +	gpio-keys {
> +		compatible = "gpio-keys";
> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&volume_down_state>, <&assist_state>;

property-n
property-names

in this order, please, file-wide

[...]


> +&cdsp {
> +	firmware-name = "qcom/sm8250/LG/timelm/cdsp.mbn";
> +	status = "okay";
> +};

Please keep a \n before 'status' uniformly across the whole file

[...]



> +&pon_resin {
> +	status = "okay";
> +	linux,code = <KEY_VOLUMEUP>;
> +};

And please keep 'status' as the last property

[...]


> +&tlmm {
> +	gpio-reserved-ranges = <40 4>, <52 4>;

Do we know what they are connected to? Usually that' FP
scanner and/or NFC eSE over SPI.


> +
> +	bt_en_state: bt-enable-state {
> +		pins = "gpio21";

Please sort the pin state nodes by pin index

https://docs.kernel.org/devicetree/bindings/dts-coding-style.html

[...]

> +&usb_1_dwc3 {
> +	dr_mode = "otg";

This is the default, you can drop it

> +	usb-role-switch;

This should be the in sm8250.dtsi

Konrad
