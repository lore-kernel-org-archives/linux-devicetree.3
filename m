Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967912;
	b=mTy4PgFnXdrOrjBDVP8lKq1sCws99rVM/uPJX1Sp0EneDZHdYLdfdXaRkpwL/J1Q7M0K
	 DWaYNWsBqq8asApjOSDh+J3hYQiIzXkR0b+qbB3ZGrA9byNvzmGVUdhTucJP1h2M0YBaw
	 W9DkzNdYyvCiwTM3eF1798b9zozlJZuaKhbW2j0JOP6NI99EIuGtyMV5AeER10ePzh4IG
	 0BwhByyfLOymj0Rp9WRW5qSbS3a4RhrEDhwSD/gMIVoC40MEHUcYAa2vh/UBaRMBhXnIk
	 a3H8qxGgJ4T0I2RDAIY7qWxIORXpwXKUZ8VqFcj7U2MwSWXuZysJ9k7RIcOonkBXedA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k5S8Fe26GLJnq3uammyfJaU+4I2TEbZuNBoPekCWahU=;
	b=ziIl6oRykDzdiIdoBroVywtsGfQAxHiKXqMfwvsBPxxyM5CmqOj2r26LRV/IcWPIQn7m
	 +dtHO0bUwn+9GAzuxRTlKAdMLDqwKgl7+1RPF06QJ79/89H2MtyRN/CUiB8bpsLKVCaFU
	 1KmIctJX7orc6E6v3CyXxruLHrbsWlhxfi8Aa8Hb09zOeRLjjLhADxKJDeJ0jRcgUcvqo
	 knPUQDNL24xCXVjARfXq/+GyQ8pbSjTZz6pGIrqOTfH1VifQeQp7jHLV6VC/KjqMaSAWT
	 Ws6ivnKpk1ek73PDmZCM6xxnifn1mvhAx9RV/jgXogtcAB1+SC5mTEJVQ1LIBJSyudg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KJiFVowU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UPi/HQvk";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7C0606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F7C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KJiFVowU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UPi/HQvk
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u68c2975164
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:45:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k5S8Fe26GLJnq3uammyfJaU+4I2TEbZuNBoPekCWahU=; b=KJiFVowUPJtNLPZt
	1IcGb4dlDB4pstY3y7nJRm30ixKD/FaiaHz4BdLZl91Wt8em48X01Krf+3wvpLu4
	lU5gjBg4ghMNZpsfs9MhpUCtFK2dV2r4P2aeLtd+gszD3SmpafZf2+2OyTMbKUrM
	knYcVEXgYltztOicdmS1WA1qWhBhGywAKQiZY9hDLSfKxyYJQ4SVLrR636qFVGnB
	XVlRKweXihcDL/jMw+K8TBfiIdZi3GJegqV8GfwePwfqVQLk8SWwvBDcZU0KLs3I
	oh1lT2PKW4B4X9drRjwhYlUidnnVsB5HQ6xe+iLqEF3LkSPkHVDCHAL1CcC31OqI
	o4Xl4w==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hd9u5v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:45:11 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd4dafdcf3so743015a12.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967910; x=1797572710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5S8Fe26GLJnq3uammyfJaU+4I2TEbZuNBoPekCWahU=;
        b=UPi/HQvkc1y8uHGIN5JHNpf1EG1+LAZ0mhUCA6PqM6mc6azhO7tbejV2DW0TlBF3lS
         SxGUhJVRxDROxRfkvwP1y3vEvad5VCAxGwzJjdc4L/NEsoQss2yzG+f2p+CCYBgB0x0W
         lWwslkqKd05xQpkOQciH6OHMFdkGUbaEaH3Py/Qtrlsecz71GZvUYBvwcxnTYAOCo457
         4rHr62BgZvOoPoJlnn7RtRFeHhB8DmPrLetmpF8+0HOtRy9hQnQ1POPV3+3yMnGbDj7j
         baTyGRe3tjA70xeAOBfjl1Jy0pdkaC9hNwYY3EsxgQVNHN6iRsiWo0Ahehqlm+Q2a3Jt
         Em/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967910; x=1797572710;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k5S8Fe26GLJnq3uammyfJaU+4I2TEbZuNBoPekCWahU=;
        b=okP+8e0XguXqOKpnFDBsAbQYJXOx7olOFXYiO4CVOXL2+PLuqgjimQvSz0xera8I8W
         FjZRXJqGbfwHTDVfIr2cXLyQ3dizl/WOS1+jdDymCj9UnhCntVn7V8s1Me9FdiV7aTm/
         abuo7OUYfVG7cpvw9osZ76JLoJouT8pJW+UMSATmJcvaM3Je+bqCrr5GuML7ANBcJTjW
         p29It/dsEswRwGNdovvjAKa3JftRaHyNRw2ccQqpDZHTW/y6zIbjA/mHWeVicfb2e0cs
         x94P7vPrnZJ+va5AV+f1RFqKkB8q7XWFYaql3DqEwWo8u9ZUFVEAdfmFdDQ477gEH7bs
         CS1w==
X-Forwarded-Encrypted: i=1; AL+hErFHrwmlAbm8O+MSPWMCfgewDP07XTN8qCU9fkYH9vQunnncn0NMsyFKd6qmqaRyKzNtkfd3zwBfWLzz@vger.kernel.org
X-Gm-Message-State: APuU4Z8loV9g0mdxgEF4zPNcGGbRFU3A3xuzVRXBqY0/Bs2p/7ebaLdi
	eR5rDZvwJZX+guWTMuis2ngFhEE5lFmooWLiGFDXA5SZwAeqRnHDR0mbEUKapwAoZ1tjsbAPBti
	JLMCSdLmbKNOUG/YG0K2cQiSjXX4kYizysyVkMFS5Ue/rGIJyFuxzjCruf5sstNMJ
X-Gm-Gg: AZFdTZfu0Arztelaepntz9Qsl73dtUgM98r+aca7qyDaQF3p4jUiXB24UMm5yB8dZNO
	3f5jQ6mYekF8IhjHTdG4RL63QdAAdxLJm1ZbBrg8puH75YIAznhfd2YTfFndv+7+CMNgR7s4tnH
	6M1Vn1E/Depo61UyMlh6lwS6YN97StX558LWWwrbvnDndW1M00lpEcUBGo3Ab4p5vLA69I15pin
	YprKP6rRkhl6sgJJl1HdADOO99waRGf4otkdjjBi2l210gaE4cLCZkzjC8zCIpve1mzUJSAfjNE
	UNb+VASeqnoMvCfUZP3U1tzg/RbV8Mf8so/AtHSFZ/TODyQRnnX0IJlIOHKNyPdPe5N7v8cZktW
	BJ9FWAw6o3IaJ2/BfN2hy80pkJGfACz3ezkFEVEO/yHfLYhoNGwtoxlYqGxgRGafegm3AnLkJjV
	JF
X-Received: by 2002:a05:6a20:7d9f:b0:3fa:7d10:d1d0 with SMTP id adf61e73a8af0-41f3197d217mr1898767637.15.1796967910187;
        Thu, 10 Dec 2026 21:45:10 -0800 (PST)
X-Received: by 2002:a05:6a20:7d9f:b0:3fa:7d10:d1d0 with SMTP id adf61e73a8af0-41f3197d217mr1898725637.15.1796967909706;
        Thu, 10 Dec 2026 21:45:09 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c708d7sm675471a12.12.2026.12.10.21.45.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:45:09 -0800 (PST)
Message-ID: <3600159b-e043-45cb-a5de-8da7d6fecd06@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:15:02 +0530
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
Subject: Re: [PATCH v6 0/3] Add CAMSS support for Qualcomm Hawi and Maili
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
 <179691257642.49414.10472956353806074420@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <179691257642.49414.10472956353806074420@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: iJPf9XOMtA5oo94GoL08cRABwV5YHt-y
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1b8de7 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=FNk1lXGqoG4URJTtXA4A:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: iJPf9XOMtA5oo94GoL08cRABwV5YHt-y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMiBTYWx0ZWRfX83c3idvw6gtv
 5O27n7RbbN7eH0EAVEWlGQ2JPaiIk/PRf1mP24AYYiLv68ttSXBIHSpTGhPFMAh/USh65QCFGE3
 kC+cqZcJ17NvBoIJFGza1JFMftpFipMvBDBrQAftz4CgHSObZcTAkJ4sid6/ach4nQdub4SEmET
 Y50eC7apFGnoUiCVJZO1h5o3lr6QsaAv5WGoDPpF67OjATyDazYxMlVe6gsHm6SHuEkauu+iKxQ
 /OqchL7I8bba/XlXV0b8XJq4oEI5zhJz3ryk9idhLIUap94FQU0xUowcj9aj3kSiNohg41ahEMs
 TpP/2szNP319RYgWD//Dj9bjhvxmFDbqJ1IJTyGVlomcWOBrHp1vWTK6nQmyCVIEfc3EpDpJeSN
 h/D06HypkHEMyPCChHbLcoSm+wI4gDqdAhooX/OQcJ+s7EkhEJsQw3Nc0D/dFPt+/HfujjWWNEv
 TjxA695fGQ/C4QOGdrA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMiBTYWx0ZWRfX7xovNY8WxH1C
 1MhJGM79m10JusvbnfAqEYf5u3kCCM9LDf362tBf2bgqMhOiQU4KCt8UO4dlbR1MhSUuMzdKB1P
 ePWXf2ySX48PJKQ76km8XBuuHSeX+lQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110022



On 10-12-2026 19:52, Tyler Baker wrote:
> On Thu, Dec 03, 2026 at 01:47:40PM +0530, Nihal Kumar Gupta wrote:
>> Hawi and Maili are recently announced Qualcomm Snapdragon SoCs [1].
>> This series adds Camera Subsystem (CAMSS) support for the Qualcomm
>> Hawi and Maili SoC's.
> Tested on the Maili MTP on next-20261202 with this series, the CSI-2
> PHY/CCI v6 series and the Maili camcc and CAMSS nodes from September
> updated to these bindings ("qcom,maili-camss" with the Hawi fallback).
> CAMSS probes with 5 CSID, 5 VFE, 3 TPG and CSIPHY2, and TPG0 -> CSID0 ->
> VFE0 RDI0 captures 1920x1080 SBGGR8 with the incrementing, alternating
> and colour bar patterns as expected. The CSIPHY and sensor path, the
> lite blocks and the CSID clock scaling were not exercised.
> 
> Is a respin of the Maili camcc and CAMSS DT planned on top of v6? The
> September version no longer matches these bindings (top region, node
> name, tpg and csiphy_rx names).

Thanks for testing the series.

Yes, a DT respin is planned. I will post it in the next few days and mark
the I2C/PHY and CAMSS series as dependencies.

It would be helpful if you could test the next DT version as well.
-- 
Regards,
Nihal Kumar Gupta

