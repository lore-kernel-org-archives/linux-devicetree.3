Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313212;
	b=U8eSp+L25+QHzGr2fx3X/1ew+mwvv8pMu52bRSCLb3h0Y8EFq4potGP/dcUD1bpB8BMs
	 QBd0jH64r26tNsbDmrafgfkeMP8Gydmzt2+vv54Ms9debW/Uo/gXrJCXoC4LvZOX332+h
	 d04Fd+NWQumwglGaL2XfQ7bqdDaw3xoKYJevptQeHTx1FJ5krKOdSznQdAq7S8oUfuJyg
	 bGMGraPvVFJnteo/JU9QeH3cxViCurGL6LFGULjZ+UYMdEew6F/5h9wYGU9e0/juwoTRn
	 lDkZeW+JuOEJAW+h7kF1DKGoIC0CJCRJ1r1R4lguAOhHTleAgvvKDr2kXYPX563y5OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313212;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qBZTgzDJaGge4BDfqIMdPputLdci23crcC3IpWFMMQ4=;
	b=qhdg5Jh1sTxhljK8xeaGSts0Xnj9kUXhcUln5jwCCQvb0C/ixU074y+pg6aVobAouJAh
	 uNFM5g1uzGQr2eEtHJdlawbuTq3oOfBiKmn1Qzkk75iVbL75aXkdZ09StRyu7y7gAdHtv
	 tnZfgaCUUM2u9/JEV9TOa+Uf1eOZuVPpXVVXwWlcI+T75VLxK3rh36JXwR+pEy8F+GAkc
	 /5u4UUqslZa+6aAIH8WzaWRywf4E65XFdAbS+GMFbncmODuK859l1scOwt0Yd+FlkbShe
	 REkl4E7N4t+vS9PyFLQEen8CbEZj5n5NkkC/0i0cEF4WTa45Og4UgqN5fLfj7+29A2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Djvs+Hpt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DGbiMqiy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A2F606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A2F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Djvs+Hpt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DGbiMqiy
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmLkR3444760
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 15:53:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qBZTgzDJaGge4BDfqIMdPputLdci23crcC3IpWFMMQ4=; b=Djvs+Hptm7zmkv+m
	UH/obgu2+xOwkDwcILwr/N6z55/OTUr4r5NlS6bnSm4HRiG2vMfWKhkgqYyeOqNh
	QeeEF3LoUfmO8p0T9GfuUMS8THkcGS84EAnD/4GZo9urlGHeSBiG2s7stu2MDLSt
	JJgP21EH9vSQO00VXXiFB8rO9M1vcZ7ElS57+X6HqZhHTPpFEm5YDtuYQRxX/uqH
	XGRymeDR1xOYkLfBJd4ZzJ82XEXL02vvNJwXHXjqbq7InRWzI/Ce24RyMsG0pIV/
	WfcGzkorrppviTqxpfVAkyhNfOe6DIpmIb8b1YL5I5X/dQQ/6g/jb2STN2tytjfd
	vvZhRg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28gamck-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 15:53:30 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so5953500a91.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796313209; x=1796918009; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qBZTgzDJaGge4BDfqIMdPputLdci23crcC3IpWFMMQ4=;
        b=DGbiMqiyjD/vkqoYnIit/yzT6mPo5YGPQn9O8jQJYFiePISYqwbc9Ojp3VU6Mx3h4m
         Lz14QBsfTi4PB4yM3WhhojAtc6goOSdlZwU2X+jbMrUskudI4OJjznbSEtsiG+Du2mH3
         1eCn4q5mu0Mfe/Dq0nhoxs8OUDbv7wveF1IsBUnXTxQp/m3PGwjJBidCPMcP+UOaO9nL
         xFTJUR2ZkivIt18+/ic5cojoAO0s1YLX3nETk7kZ5/VmyuhnqX2w0CAb9+mi4CX/yB5Z
         0QJEQge7HgyL8uy9nM4SawnmH+q9Dn+xi6dtzU7Ix5OO99fvN2a0B5zeTIBAVPHqDAFs
         7e8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313209; x=1796918009;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qBZTgzDJaGge4BDfqIMdPputLdci23crcC3IpWFMMQ4=;
        b=sBgJQF6BJkinBsilSJIWNb4z9KYBFEh8cIwM0Me6xC+oOCTS90w63s76AShLV2I34S
         s6EGaqsh3Q7sW2UDRsCquiODaV22w2bd2vTXvygorrCQ+8KEPAridrYMnxiFnigFzZhw
         JTg7feIUg20AIEKXscx6DWPrIC03Uh6fT2/BthJBUtZCCwzGJqjVxN/JYByhgDPFmNe+
         ketMIJZcWIYTtV+gUBtd7s0xU6I2/MgInw/gB1fBIdM1ql77jAkiFyHTKDiGZNTqHPZr
         L/InKT0xIr7nj7NfILQKmAS66Ny1mA1yQlpYcNoQCztCsP8eX5Ut6HuYpN0EZLEq8LAT
         xT+w==
X-Forwarded-Encrypted: i=1; AL+hErHryhvEe6jJWI0uuPOsd+PSmqb0wnJsIILFxMnQ13jq06HGSKO1pQSO79W2AkTHOgmOTWvu+/K0x0J0@vger.kernel.org
X-Gm-Message-State: APuU4Z+bBTewLr7Be5kSFchUVtaonZ9qw1euCGB6JqlEaMEhbRMoRnyo
	2SLU4SIK+iqW8YATdbMPFkFqIGmmTWwr5sqCzzOYDo+H12GoJeAIUDbGRmqLXi+wMKTQ2b3f40J
	Zx5aDsq5z9T+Ep6Qy/DKaCYRE3r4Y7hV2MaztEIbbUuhqNjHWtkE2qPuNfVCuHpO0
X-Gm-Gg: AZFdTZdyzk6OfcKcLYlVubiNpzQPnMSKjLia4smvIremePc45rQzCdbLSsh98sZFkYu
	VugxxFZjCX/Q7bjLnrQSkJedgESo13QzgHgrX5cEiK64kLmvau3ZcPMnh8aHx3Fu0/6O0czwOrY
	4UgCPk4CmfwcFMqQLp1D1kBeUW5OFYjQ8QSy08wJb97QHJME6WeIAjAr/HMt6LVuCwvOCAJfFUQ
	dgE09E+J8pKwifCJLP/SzfRNjKtTcaONa/z9xtf4OZq15Q8suUA/t4Drez55NYxzJspPsejruxk
	hsRQbrGOuyaZuzFTVH8oh5vHHW0Y0JVecm7FsrpwayCqinlvY94z7WhPRtKfL8EjS7PEPOyKYq9
	94Yi6wS+th2EG74vrOeF7TyCxUD438X7TV9ZCNioQqrdnWQxNxpYXPpImO0j+61ThAQPmaA5uN8
	JAbFKlM7s=
X-Received: by 2002:a17:90a:e7d0:b0:3ab:e588:c275 with SMTP id 98e67ed59e1d1-3b41c8d4881mr40402379a91.20.1796313209473;
        Thu, 03 Dec 2026 07:53:29 -0800 (PST)
X-Received: by 2002:a17:90a:e7d0:b0:3ab:e588:c275 with SMTP id 98e67ed59e1d1-3b41c8d4881mr40402363a91.20.1796313208961;
        Thu, 03 Dec 2026 07:53:28 -0800 (PST)
Received: from [192.168.1.102] ([157.48.158.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784eab9sm4964895a91.7.2026.12.03.07.53.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:53:28 -0800 (PST)
Message-ID: <9a78a041-69a7-4917-a0a3-c48d331c8238@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 21:23:18 +0530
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
Subject: Re: [PATCH v5 2/7] regulator: pm8008: Add PM8010 support
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio
 <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura
 <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta
 <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa
 <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>
References: <20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com>
 <20261116-pm8010_i2c_support-v5-2-5626ba17c0fb@oss.qualcomm.com>
 <179572311831.838304.7206356885620187961.b4-review@b4>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <179572311831.838304.7206356885620187961.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: gNwxDVjV0yqO4uysd_pWQ9NVarggMVDV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfXyQ1JyiSDwAEl
 57fzpOpDZQyTXskkFvvFQxcp6M3zJAKxEU5QA7St15B6V40huo2MCx4tdSG7GnlEi7owTv7qI+w
 fCfP9NQOG4HlaZYBjTLL0udXjDBN6s2i1T1C3LBKKjuly3ylTkaYct2x+fN4YDKWUVf9skqy0bE
 UhPaO7zSYzR0D08n5Lq+1ybuxZSylgJZhrcQWI681G1m8wqBu/LDqVWmuE1R3QnDYCiR6ynkkAE
 RlJmxKqMKcjU1P0pt7a70aEI2PqZ7xyktF+eYO/4JvSMdr3FRy19GnvpK2/3OA9WwTkxNmA427S
 g5bu8IxvfsdHU3h/ar9zoi5XCK/Wxyy7THmITNoeXaZGM4hqyuWr8RmqDV4kRrLe0ctjidrWA7z
 E4vkyXBoicsEXPXlBC3WgzX3uKKaxg/xj2SDkmZGC+PYpcrajeZ6nGhNVP9yNUU0XIEOwos3oUI
 dPwLA3WbpnCotJNs7tA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfX86fJvISShgtf
 K/Duow/2fhSKDp5ytythe6uCPkLXI+AVBXtdPFy+wj2Y48LxsW7/uUhTgeVvuJ7TrXvNWNU5jxl
 4z0akEvbkx9RLyGhkMCGtgn1UMSvrew=
X-Proofpoint-GUID: gNwxDVjV0yqO4uysd_pWQ9NVarggMVDV
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b11907a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=aDZQcBGyHTBaoMaea+J5cg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=D_Yxfhp8BLTQ2vxkIHMA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030062

Hi Mark,

On 11/27/2026 1:28 AM, Mark Brown wrote:
>> PM8010 is effectively the next generation of PM8008.
>>
>> Like PM8008, PM8010 also has 7 LDOs under it which are used to power
>> camera sensors. The PM8010 LDO are of different types from the PM8008
>> ones and have different voltage dropout values. PM8010 LDOs do not have
>> a voltage step rate configuration register.
>>
>> Add the necessary changes to support PM8010 LDOs.
> 
>> @@ -145,18 +190,21 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
>>  		desc->owner = THIS_MODULE;
>>  
>>  		desc->linear_ranges = data->voltage_range;
>> -		desc->n_linear_ranges = 1;
>> -		desc->uV_step = desc->linear_ranges[0].step;
> 
> I'm not seeing this uV_step configuration replaced anywere, don't we
> need it for PM8008 which still uses regulator_get_linear_step()?

I don't think PM8008 uses regulator_get_linear_step() anywhere. This change
was needed because pm8010_pldo_lv_ranges has 3 different voltage ranges with
different step sizes, so having a fixed uV_step would be wrong for it.

And considering other places using uV_step, we have changed the .list_voltage
callback from regulator_list_voltage_linear() to regulator_list_voltage_linear_range()
now, so uV_step should not be needed there too.

Thanks,
Jishnu


> 

