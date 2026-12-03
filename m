Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299733;
	b=oeEEZitMj5NxP/3LhlqHnDGYAGb5ljqDVFsJJITmdl8kmxoKzOcci0SgxuMuCx36VkqB
	 KZDuRvMwm00syztHitEO6utp+psLaearW9J6Sne5M51ypnAoj/TXXX8Y3ui1kFs+ulwRv
	 jhs8tpSUqtF7vY69XHqiRhOQxfcVR5nPKQE9FPp/AZK7CMP1RpEjVOqEJHkm+oMD8gaQR
	 yhVqTQ8lzMBjPpWWXrTET9C5cvPx/UKX4iPZC/7cy/PQR7tgI4RobYVaerJCbp76eStLt
	 qG2NO9/MNZ1Hes8PDtZJR0E5yEpnYuR2csCqdx34IQhxsDWVtccXlOxhca6rga+CMhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
	b=Yrt+i4n5zYDFHL68VxYFtB6JTpcTeDiT18ho/gh5WCE3kIckupcpRlZwiEXrSAfQm9C4
	 fXW/hA3zBW0fI1ZCTvVL8NG5MBMyVVDwNLcuZbOcRB1t4gDhfbaO5ubYb6lzZT8mRU1BD
	 E0BRdaR116h44AV6ODYe4dYTG/l85dlbu9SWQu3RY9wCmyVpbJ3uCHrEqnP54jKkkUFYq
	 uoK6PRbS3n/q6u8ubPr99xIshkqOe3r+FIdX5vzsvOHEDuDiE1A/SrRBVZnn8jYrw3SjC
	 SUknNWvEr0gH3uf/liU2W/aeJq0GYX13q7TFt/+Swq7Z04Fnl0azQOn7+FWJY50dg4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GUCQER6s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KecMfr4X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1AC606AA74
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B1AC606AA74
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GUCQER6s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KecMfr4X
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGFUx3707378
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 12:08:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=; b=GUCQER6smnjFmHPj
	uCuicqqoXFJGJXHXu+P1AyxjWPZeet9edamoUkLmt4SsbQ7j9l4UUTg0JiNQ6eA1
	X9JwktTOZa1NDiQtl9kdOaJlqFiqRUj+J9SWmmKfHhRVCcaTyQXniICOW/XMJdS/
	H3GqLeaaEfIhhXf6xhrGJtlLTu1aSBlCdCoASZzlsnV5aSfuASFCfk6N7a18VYSH
	9hYaw5AO7TOK3Msbk0guF3qRXO8o6D6J1i9toTviOd4ZZTYF3gFkLp5Fqdj1s+4l
	pHPU8+wwEuf8npijgV8Bkw2PqcHkiurSp4HbsnY4cpDMct4nEUla1azFNHgEsXam
	0OKBIg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5rqsv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 12:08:52 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5edfa7703ffso800066e0c.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299731; x=1796904531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
        b=KecMfr4XnBJJF0wG/EDcXitgsHdTnE7mcoUPslSembMxGeb27A7KiGEK0Aq/ERE4+/
         loqtH63eSdH4QMcu9f1bigQWogvgygiWHQ9F6tWGouf9AFkOo2kDzQ7POXRSOb8Ge9qg
         N6QfVO1B1Az0ePIuulL4x27z8+j38qkcetNTLKYYEA0aepGwoOhG5c0xqRMTxVWD+irA
         CePCBtdKQ1u3v/h5+wmpavgletEzWeEBYZIpsDxzkZR+HrIDcEjZQzKhP5vegzM3kYMV
         BzX0ExhTKhprNcO1q8I0ku9KT8yS816vb/3r2pl92j01PnD2iynY4UnUckgAwu16ktam
         HEhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299731; x=1796904531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
        b=zjmTZS7bwZFSrjlcuZPJTIDtxN/HpE8r1Erlqym3YnD4KUYy2yE2RXoxjKLZ3FDQQQ
         1unPJUQVXNlSr3l1W6985HtoDqKS1fA9J6lQDzx9bGP1Y8IAVpSOls4zgYoqMBMqYP/u
         ZrixaIzuGF+e75x/GGMFBmFi5YlJfoVisCHa270D35sSP5usylOk2pxWb2yL0fXd76pr
         QojhT8nGsfb3cOPOb+0Xcu71XvCBKIl855P7fOYBaspppLb154hrlhwH+ND2fRrKhmNA
         3RUejPo1XNeBkcRDrFN2HrkwOBVYJVjJkNFYcbiUG42C3xJZ57hOfANnwlLUUhd1IlTF
         IPZg==
X-Forwarded-Encrypted: i=1; AL+hErErJTzxNdas6Ih121BKwAvXAacqMBoofirRXP5ge6SW7cDYiHWnWCrvq/5ywFjNd+DjP9mXZCzEkXgd@vger.kernel.org
X-Gm-Message-State: APuU4Z/oxF93pHf3soHVG3ZKDnfMta4hd3g6O4AFV67yv5YznW6Y4Cbl
	4TIk9D9ZkwdR1fSY11uqftWWYU3QLiAv2dsD0AF+SBIl4AOvjEEhh+HHpIt97nar8CqYtZVHtQF
	wpyWATP3BX+1BPyeQ1dJLwikyp57nUHSzIZi/0n7IkfQcppwzwQ28pmf/VIVCWH0F
X-Gm-Gg: AZFdTZf8tTcBXOtH3QqTwpsIqXrEafhmBpfZHSlEWsTpvTLhfOvuuEXZpMYQAmtgzQh
	OTgJXLU6dQyMi9Q/oPu3YWyZMC/9vBB9e/tSjLUqnKvD63Wkqj2zUXr5DVRTxfH1mGC2/uYfYPY
	aQxPif+tgXQS794p+FaiyoHnlCp4z92qwh0PG/He+w5xUbd1OKfRJpYigkKZ0nnFL7KmmKffXgB
	+w/4nWwP1cnMnzatTOR7MtNgw7fuycgNzwaKNwWn0kgGPcIOA6xX+R9p1Kx72Qa8rBBuRr5fT+C
	RMtsp7MvGHUYd53W4zqzhqhuqXen3fbvXr9zHFqvb7SXoDMil5XcWxiqwdfmpBZ0rytb8efwZmt
	jM2uV4ueaxUfx/SwL/s7GmQb18/TEM8OdfscDJthUq6Jbjm1ifmHcMJt+1FaWMUcWypJ2Ow==
X-Received: by 2002:a05:6123:4247:10b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5f00f8d8989mr701566e0c.4.1796299731406;
        Thu, 03 Dec 2026 04:08:51 -0800 (PST)
X-Received: by 2002:a05:6123:4247:10b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5f00f8d8989mr701535e0c.4.1796299730870;
        Thu, 03 Dec 2026 04:08:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b001172sm1468003866b.79.2026.12.03.04.08.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:08:50 -0800 (PST)
Message-ID: <0b0cf9b3-4c6c-4b98-b62b-2c28072d8bdb@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:08:46 +0100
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
Subject: Re: [PATCH RFC 05/16] pmdomain: core: Support subdomains without
 pstate propagation
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Mike Tipton <mike.tipton@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261014-topic-qc_clk_dvfs-v1-0-3041b788e9f7@oss.qualcomm.com>
 <20261014-topic-qc_clk_dvfs-v1-5-3041b788e9f7@oss.qualcomm.com>
 <CAPx+jO8RgKnZEH=H5vD2PkXU=q6n3iApgQSgDyN8YcG=rvQ1WA@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPx+jO8RgKnZEH=H5vD2PkXU=q6n3iApgQSgDyN8YcG=rvQ1WA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 3-z9DWWV3D5M8O8tOgxfTmFDptSQKFT1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX+nvJQ2DFc5pd
 qau2/mR0MQjARqtEjElHb7Ue6WTiVOA+8dBQtKcDha9TFqvxRQoS/5oKwpG6rKf7swfK0DRUVk6
 qh4AWWAHd1mP+ZYsI9QzKF9BpcycbtWLgrB8pl3t7JN8MNJ+/19DAxpXNxNzYXvtPbY8HPJUflE
 s62FHVtrLK9XP37/NG4pb54hKBXT84r1L5IXxSGbldo3hijkESILkpTs4Ra8VhfG/jkoT4ZY5uR
 gCCNLczJY7dci/RYE6swcohyPazToLV6IFkiCFVOkB8PmTO1Bm7QecdKFqgq7iWOqt4CkwvOdw+
 wopp6MAgGcHWnhOPLRzVSKc+oRKFo6gRafuY2gYQceg1WNrcru0o+HBxCtxVIH4wSqdcRUWpc6G
 JpG5hWbAFkK8L0n5y6rfzu7wyvx93cYVmgl+CD899rx09dXIIMH3b6LPXaNJG2xa9Y8+hNPUMXM
 31GQZWcOxEdwDyS+qGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX3MPyQibfxIUV
 +VFbIRJ3mq8fCgngtfJV0JE+U0yUOfGZfQyNWKjzTa93jBieMoHwyBl9WFn9CipD+1fGYU91NCg
 di8ziFi2BrArgAY9Y/+7taDICpdp/6w=
X-Proofpoint-ORIG-GUID: 3-z9DWWV3D5M8O8tOgxfTmFDptSQKFT1
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b115bd4 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MMziP-9YtKDh5qupjgYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030048

On 11/12/26 3:28 PM, Ulf Hansson wrote:
> On Wed, Oct 14, 2026 at 2:21 PM Konrad Dybcio <konradybcio@kernel.org> wrote:
>>
>> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>
>> A subdomain may need its parent to be powered on without requiring its
>> performance state to follow the child's. GenPD currently couples these
>> requirements, so increasing the child's performance state can also
>> raise the parent even when it only needs to remain on.
>>
>> Allow subdomain links to opt out of performance-state propagation while
>> preserving power ordering and active-child accounting.
> 
> I assume it's intentional to do this on a per subdomain link? A per
> genpd flag/bit is not going to be sufficient - or is it?

Right, we have the following topology:

--------          ----------
| PD_A |=========>| device |
--------          ----------
  |     -------------------------     ----------
  |_____| non-propagating child |===> | device |
        -------------------------     ----------

> That said, I guess we may need a corresponding DT property as well, at
> least at some point, right?

I would assume this would be handled in pmdomain provider drivers
as they carry platform specifics anyway

Konrad
