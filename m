Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295484;
	b=ASscKhoLFZKaKZYPzHn+xBLyk7sD5Vk41V8LZWyRtIxKfT/RztP8VOy0pYMKUEOLKl7S
	 OAbMuvyCEpVOTURUk+3Fdmc9JO9HTlcehxDO9S677Vul/otnuMuKM5AdtzfHFnRyITtL4
	 OPEnWPTiKUpI3uUIU3ei25zdO8PdzanMNLv0MFClLH8QsPCKYThTtJLEECPofec1yJXBw
	 toEfQDtofe9MMuHvn2uWZAZ0Y7MCWvBmKqt6rDhbUonXzDTGsruSsKjmNXfAkS+31syiO
	 ub47OfD0t4Ikot50nZDNTQcGOFE7JDHMZZ181WEzXoTx2oGUxMCzZgbRNadWePVlzDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295484;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=blQiZgCsGqzEK7D/Yt08OMjSw4D9ufBp8VBWwetizwA=;
	b=5UNmcUZ+CvMMumxLSLHVMiNS+snnJhC4w7OwuhWwoQ32WoDL74UdS+sF8tr1ZBzC33Wb
	 AJ4N/CkG5Rlvdtv7pVYF6HlTrxVwl5lxxaD50rQO/0OZkdLceediATqtXCPbcBRC61+UW
	 JzWZth22Pn3H/pqTiZs+VecwwLXLgHBRPU/LveZzT9YAyIfMid94p1REYimkRKTdw4zoz
	 MEI0Zkq16am5xTiQVm4OvpAnGC5+NwrqCdoIMxfMyoFjl0rY0+A5gMTB6MP05nMZKIG8z
	 ehSvsunwITXNgWkvXdxpi+s/g/zBBhHaEyX/ZS/KnevCr8oyxzSZo6p3ML7BsKebpjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZtcOXaHs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFmpTscz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD733606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD733606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZtcOXaHs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFmpTscz
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN7Od0700914
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:44:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	blQiZgCsGqzEK7D/Yt08OMjSw4D9ufBp8VBWwetizwA=; b=ZtcOXaHs7fg6Rhn1
	w7Lqe7gyynNmHp7NMCww64csg8QQmoDcpAlnx7pdHvoWWlpjodsFaytNvnmMFXV5
	t/nCL9JHaR4lvUdqu1fluLohjqqmAYFfL+Uc5H9JucEr1kkfbGbD5YYOGYWP6qG4
	b3nDNxHhUsEmL+sFsz+iyg5IF1HL3MMCY3GnEQiU9OLZk16M3CI0+VJDLm+8myBb
	CYbUXNflkRcy69gypNPAIfh71Gf+i6C4ZBKiqWJXhNcoId4V2secQ5wFf06/2hxa
	cPFc9p/a0Fgp0CJfc5qzAqJuh4ea/tReDjSnLnlO7Gb+1aXXXfs3axfGaC9NvhxH
	1/4DEg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd9bjdu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:44:42 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389f9109379so449803eec.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 16:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797295482; x=1797900282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=blQiZgCsGqzEK7D/Yt08OMjSw4D9ufBp8VBWwetizwA=;
        b=TFmpTsczFjYzaLLiYGqlmfn4BWMBRUghEUhGhwOvWil69jKTXop8nwnxcpAlovn3rN
         sRILPpUcx7dYxAAoYTOPyCOOwKajaUBBMyYmRa8Qi2IjesnDcaBiQkh4eeI9h6kgXM9k
         BYnbyhO8LMh+idXmygTGsqjbsZvgGnjR57v+/Du43OADp7pGBrigp++ntJw6FidCtLU1
         HB0X6yI5RFVRYbHCmjbeUUhcO6FHQLuCXhiqVDFra6cTfWs4OGJUR7PKY0LIpeXNgAN2
         3GfstaH98xyjDS4xGyQ4TWks4X8m7Ll0Fz4ryqZsTUZuTlbCvTssZdYDx+F5TnDT3doT
         yXYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797295482; x=1797900282;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blQiZgCsGqzEK7D/Yt08OMjSw4D9ufBp8VBWwetizwA=;
        b=RZgSQpJXLHmBusVf2vt2A4AQUlRnWkAlDrV1/w4maO4Kdq2+OcxwIYGpNUGaJ1/Skv
         GBaTpUguVKtWnWyJYXC4DtEALRnfFLJl5yRK5bFUKYCuJ/uXmGV/o9chy3UtAiP9oaTa
         Z+XvyzMcjuiOntQrzpb7OdJJAeZxNWFFSIW5QLla4qDju+jTgnLO0IRaE7RXSiffDW7S
         I1lc3OcnhAVVHmQfTBHpF8bj8sFKsatYG2bQz2kUTY2hrcm+Tm8JKX/4qxYgsGitVzIV
         RSVaY6A+Dip4gO0Zali1rmOE/YxmefUi99R/iF53YgFGT3RhzB3+9XjdOrDEASGeH5f8
         fmEQ==
X-Forwarded-Encrypted: i=1; AL+hErGuGNaCa0vj6xfQeyDqJezom1060XhwjC6K1QDu+x8Cim/EzOQPDWuH4e3IdYafO387EFWYPK97obCH@vger.kernel.org
X-Gm-Message-State: AB4q+uGZWrC/DmwMKpDqkU4vLkNsoZ43nLN1GtvxQRfXxgnQXx8MCxoD
	y2Mp6etlgHQk+8kTbNLStn8rnSkp78s5leG7Gpg3z9UjuLaSlZJRQU6EdnLy8fdT8T4MFNFKWfD
	6I8n0FgaAv8vqkRHku312cmkz+8fVZyBRCAYmqAfrtNiwyb/3IQL6z2vf4Wu3cSE/
X-Gm-Gg: AZFdTZdcbJQC+/4ca4rn9TQM5Su3JiryF1h2kUOeAyB4H3Gf2mkNoDyeH2c+hnvWtLn
	y+8a7e1XJ8yl1JnKo1BknyU0yZae2SfZ+QhWbbke5uBemUlw8QbIoiRcYIKzmRZgSRmWWnabu9E
	8G5ZonM1E1LXitw/+6LVXWwFPPArwTazboyq1r3/m2oHya3ZtXG5GjN7B3BmxMYfbDqucjGUtIE
	RnpIuMSv0PgTPQQrzVOQOXxEyiwYGld2v8xof4wXvko2vkGEGYJ/aX2lDQAR15Sc9442EjCbmUK
	pyJYNVI3hjvbrHgIglGeUjMfMyum0zGP8Z7JWenYGYEZFuipOK/5tK7xi2EfOC64X0IiNd7LPdc
	rTL8h0IqqF6GuwrZUBFLrAFsf70GxiKCQ1sPjD6iORFDRDFIJcscs70xXjQL/tpzEDQyja3wjLq
	xV2+FaA6oDkFbVtg1Sl4SKM3FxIbbr
X-Received: by 2002:a05:7300:3b03:b0:377:678:2309 with SMTP id 5a478bee46e88-389fc93c6cemr10710122eec.15.1797295482192;
        Mon, 14 Dec 2026 16:44:42 -0800 (PST)
X-Received: by 2002:a05:7300:3b03:b0:377:678:2309 with SMTP id 5a478bee46e88-389fc93c6cemr10710079eec.15.1797295481608;
        Mon, 14 Dec 2026 16:44:41 -0800 (PST)
Received: from [10.62.37.63] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a003basm583341eec.14.2026.12.14.16.44.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 16:44:41 -0800 (PST)
Message-ID: <7acb9535-c0df-4ee7-aad3-5385c4edf5d2@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:44:40 -0800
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: Robert IJtsma <robertijtsma@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
 <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
 <c3909780-4c24-47fc-922f-a542e3b1d151@oss.qualcomm.com>
 <CAPcTEm8BeLLXMx-svT-Sb0UE0Z8C2r1oBfh5JfEv6gChnLb6mA@mail.gmail.com>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <CAPcTEm8BeLLXMx-svT-Sb0UE0Z8C2r1oBfh5JfEv6gChnLb6mA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b208d7a cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=lNc2FUPIy4GYjGkubN0A:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: GpYUnnwnfOok6KVMpusYdSzV8BHG_xW_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMSBTYWx0ZWRfXyLrcIJA773fo
 BnH/3cXhHaRe9S/tJrsZAuo5oIqsuSOronCGo71FB9VQijKH+yHXfB0KA1TCojuSPatTob4m/5N
 RYffQe1F6dHwdS4Gf75kytHlcCbP7L/VyfIGoIOqfN+VyKOYQJEVZj3w5rUO2uMZW15vS6ZzzKK
 q3hgsGujbPFH81acLhQ8XwovuwdV6mKLx6eirMmAKAzByAbu+1mKHm6gyEZg9o8hpjmv4IJ7tlx
 saykhTnDFP/tjhEgQmq4gXK2dQ1LUIcSCnzP7hUSjpDVl9ufiZuwdRzEJ+mS1dqJEquUY6L32uC
 OHW8H3GsuWNeylVvlpVdljwmZn6iskpOusn8RJ1AcBRdiNQGODQcmGG8AL7XTRiATPZb3vkXDVa
 k83TV5fJ9zwnoMizgCA0sHhkFUoI+NTWC0dFfV9r2OUDMHImkOu/4D181OrhjbNn22e33ez5lrh
 kBUBcfgT90jRsQTgqsg==
X-Proofpoint-ORIG-GUID: GpYUnnwnfOok6KVMpusYdSzV8BHG_xW_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMSBTYWx0ZWRfX8d7hCiVrnicy
 YySPtycqLTlqGQhigx9Yt1HXlxfUbZJsIl5y72DN0rd80medxOqKc8QdhS12+LRtjJbTFPiPDDZ
 MHPqwpcs3WPPrrO61X1wWLPeCK5Qg6k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150001

Hi Robert,

On 12/14/2026 1:35 PM, Robert IJtsma wrote:
> On Tue, Dec 08, 2026 at 06:50:27PM -0800, Vijay Kumar Tumati wrote:
>>> +			clocks = <&camcc CAM_CC_CAMNOC_AXI_CLK>,
>> Does CCI require CAMNOC AXI clock on this target for any specific reason?
>>> +				 <&camcc CAM_CC_CPAS_AHB_CLK>,
>>> +				 <&camcc CAM_CC_CCI_0_CLK>;
> 
> Hi Vijay,
> 
> Unlike downstream (where a separate cam-cpas driver manages
> TITAN_TOP_GDSC and cam_cc_camnoc_axi_clk on behalf of CCI), upstream
> i2c-qcom-cci attaches TITAN_TOP_GDSC directly and enables its own
> clocks during standalone I2C transfers (such as sensor probe while
> qcom-camss is unbound or runtime-suspended). I followed the existing
> 3-clock Titan entries in qcom,i2c-cci.yaml (sm6150, sa8775p, sm8550,
> sm8650, x1e80100, and similarly sdm845/sm8250/sc8280xp), which include
> camnoc_axi alongside cpas_ahb and cci while TITAN_TOP_GDSC is active.
> 
> That said, I noticed newer entries (sm8750, kaanapali, glymur) only
> take cpas_ahb and cci. Since Andi has already queued v2 in i2c/i2c, if
> Titan 175 does not actually need CAM_CC_CAMNOC_AXI_CLK running for
> standalone CCI transactions or clean TITAN_TOP_GDSC collapse, please
> let me know and I will gladly test dropping it on Surface Pro X SQ2.
Yes, CCI should never need the CAMNOC AXI clock. It is only required by 
modules whose traffic goes through CAMNOC over the AXI bus. CCI register 
access is over AHB, for which it requires the CPAS AHB clock, while the 
core itself runs on the CCI clock. All communication between CCI and the 
sensor happens over I2C (GPIOs). So, just the CPAS AHB and CCI clocks 
should be sufficient. Of course, TITAN_TOP_GDSC is also required but I 
am not aware of any dependency on CAMNOC_AXI for power collapse.

I think it is safe to remove the CAMNOC AXI clock, but if the patch has 
already been applied and is consistent with other targets of that 
generation, you can probably leave it as is.
> 
> Thanks,
> Robert

Thanks,
Vijay.
