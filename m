Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333123;
	b=dARi6eS6fpx5EgVxdWDtV4Gy7nOAcoV31OOW9A62+8T3b6Mdu339RajvfE6D30CvJbbu
	 Be4ruYtEstZ7O2gbVgdzqFoARQJ1/8JUxXxQxSxmv3AI1pllPNW8o3EbdvM+RCOR7oI4l
	 Vy02vkVMi9YYbmCxYzjUQUBQInu5NInWJivfTfCHpt5rSSzU5tdaC0cjS8xo5eYmnZmZQ
	 fuCSALjzZxG0bhebVHgyeDtjgOvCp9YoN6v9MwPppL9j51u6WsJG8tmAM+r9CC+Dlp+O3
	 kwIbquwTYkZmYt3r/7pqtk1lsuOVzK2C+gOui47cnJYcO11PV0wY3ztA7vJiTmDB2eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hfj2mKfdWQRsd+BTjpDGWZCLYsO2nfiaH3yxA58Xoxc=;
	b=3C0uwMhTYJ6sY5uo7vBXhGQ2LqPVXsSN83Nuh88vavILP+Gwft/GR8voGkQFaBpwQ+td
	 WF6/zBVIiPLkh35ugJ+bMDKy+jt9TauiHFCbTlzLuJD8+j8nM3l1sWPj/qp2BzInTl8n9
	 nr91HkYhp3z+X1+HHPXfXsNqccKR7GS/RBlH9VewMG7sufMSL2A+uowcKtSz0AS1nsZWU
	 0Y08AG2W0II0t8RJ3p4jlUNbRckXx1rZPtLwTVYLeX27gju84uzjnR9VItKvpxERwT0/5
	 72aBsUXR/OYtfPhYnAhv6aytm8YG1Hw+HCoKniSUaF3AbXKTol4PdyGGKbsgHDjz4mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pwyWdwvS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epq95FEL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE37606A327
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE37606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pwyWdwvS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epq95FEL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nDpl1748462
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:12:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hfj2mKfdWQRsd+BTjpDGWZCLYsO2nfiaH3yxA58Xoxc=; b=pwyWdwvSLBxO+imX
	3LextkUd18Sm5NswVXkTPGP1+eg6XwVJUp76Yyi+XlxzYlco/5n6ltlaVrKiIlcV
	nlDDsWfZwVsSPyAdFGw4W/ofSslORJEr+mhAYmJVQtD9Rgk63bkLWLQoPYz427y3
	Mnx00AcIGV37cY4tO5W2Hu+ylM4KuMPKcr/shsd9+kg6+eYTetbVfw2TNB5ixJAJ
	UMuM98RjoehHEPpm1Q4hDFj1icPe9m2QCpKo2agAi27YfCrwhAYxbMGqIdY586rO
	mojrxU4fjInumluPDI1MddrH9xmKK2CVRqj7dnB1g5nfS9l1EFz84zD0cFiLUiO3
	7k/unA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma169f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:12:01 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso589750a91.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333121; x=1797937921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hfj2mKfdWQRsd+BTjpDGWZCLYsO2nfiaH3yxA58Xoxc=;
        b=epq95FEL/HXcql9ReMkIqMk4pOg4wOBjt7BeKany0feSftHegV/RXVodFHfpAv69Sk
         kzJZ7SBDD4tnbKC9nqHebmPmYCuhHSkJ0H8qmFw0P6C1tRHpGswEG23ZwUzV0vRmxgQ4
         2tf+0LBWgf5wTAN+UvWsojL06sGZRgWXQ6jGSU8Ye4jI1OIfEg2lGAfHp5+oDanNT9PC
         gG9CQwrSmbYcgoqPX+aaJu+6eCxn8uovSaf2uKsdJoBANMlzJidT2vGxxuy81uNyvIcz
         Nqu/g3dwxyYcvtBUDoDWojM44VznXMWq2UGxqjV9zdv4M7PclwX1PQSJJ+IhR3FpV9kC
         vvYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333121; x=1797937921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hfj2mKfdWQRsd+BTjpDGWZCLYsO2nfiaH3yxA58Xoxc=;
        b=CExr4zIPsrFFLE1oA24PyYLJ+99Fi7qEmgl77QAg3Q3ZjPlo+u5Gfs73c/WEoUufCo
         4yK8Toffh9YURKxPKo/5r6HIAYyD+X7S1drw7aKgeMJFUArXMc229LBTDi7vUNfZo9Rb
         ZlLAH+p3q3poolFiNJnJFze0QQ8l4ulOBLlJzVBHmWpjuM2J1aoEfq4SMJnplQzRxahn
         50EzLT5xtxBQBASIiHncbckOWOzLzKdVccdYHDGxknYqFXs29Im2VKKyZrvD2FC0w4oM
         v41Wjn39ZQNCeCpCKDe21+m01qdIeJPUAeJG+q/i3urqWEsFkOabZ+DYwxc0qkDlkac3
         0kzw==
X-Forwarded-Encrypted: i=1; AL+hErHKO0MiRNsc4Bhcjog20VepO7yA2TQuZbdOpjrsFgQIP7C3Dimj3/vSmrtE6AwqmaGYBX5/9px6tb8g@vger.kernel.org
X-Gm-Message-State: AB4q+uHhG1wOV90G+1/YmYx8P+MNSbxDqfd41/Tj5Lh/3yCeMyNWn7Ib
	Hf4VlkON6tI2Wz3oq/B0Cd/eXF/M4VbKGZk4jAizlbOTlLCghT1niuP4Z6xm6q+hiLLDrjaC5mh
	1hYbm4iOIirynnjTTg+VEaKEKsjhrzryc0NFWDb2ZJ98VCLFEo5zoJ2gNt7kDT5Hu
X-Gm-Gg: AZFdTZeZPBDR2IisMgHEZjSDh4GFHSUq4CUhhuM6iz05DR04NOtsLeCq4QE5insyS0E
	YN6lMZ8+tfl/BSAopJ52YLlTs+ChF/hJDeDHCWFcuZEz+i8wZPCdiS3fRlCcJu6riF0JDAc5UZL
	Y+1UQorTqDlKj6trfZGaoni/E4N1mAR6waY5m0itDUSVYT4Dn1MoYfc3hpPXlWlN3cRA5J044to
	k1UmENfXkmOgrHq8NeVZwdOIFmFftGFE2/ajd4OIh1OYqxQ6jW03zxK5LtvgiM1knX7RQkiKTW0
	qz7IqbR/XfoqEN5tnVjwSSle7FcP+rSHK2LE/HEC3VgMtW4edPt95Qzrn/ktjD3vpkjpNCV4+YU
	CxIqamPY9yj5i/Xua6kR+Jfdrd7CvkhapB1fmy/j0zp7Ol/ZVaBvP+n45ujMAMBFOs34ep0YFSQ
	==
X-Received: by 2002:a17:90b:5810:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b9313d49b4mr1851191a91.46.1797333120654;
        Tue, 15 Dec 2026 03:12:00 -0800 (PST)
X-Received: by 2002:a17:90b:5810:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b9313d49b4mr1851161a91.46.1797333120169;
        Tue, 15 Dec 2026 03:12:00 -0800 (PST)
Received: from [10.219.2.244] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm3490719a91.8.2026.12.15.03.11.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:11:59 -0800 (PST)
Message-ID: <13afecce-9f5f-498d-b820-9e3ee0546759@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:41:53 +0530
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: add Monaco Draco EVK board
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-3-0b603afa1328@oss.qualcomm.com>
 <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Content-Language: en-US
From: Karthik S <karthik.s@oss.qualcomm.com>
In-Reply-To: <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfXwNGPdmKievx2
 1gCyeoJNywbdusNCxRMmu5F+F7FLhadAfkgCDCB9hvUj5NXhd7EoxLZAZ3Ar8jNdNqmq0/6qRVW
 H7JMYknvnHP6xdbjr8inLVZFenFYrqo=
X-Proofpoint-GUID: YEVwnRwy_uyQNKzZ_IOR1-Do0FjgIzi3
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b212081 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=k-VbekUVBQB-toTUry4A:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX7uEGWFjtyHJL
 ljoX9PkCB7X0+6EHUNOB3pmpex45v2pXXUZwVmsbtJArnH+N8pnmEnjWHkYjTVi41CLyq/ZccQV
 XWrv0GKtpqp0pDSjjtuqVLdkdh9PZVHb5IIz7jVgnmgZnk0tFkGzYDuiVlGMtMIrLQ7ndPvzNVH
 ReniRoLKSO/sKWgm7Y4f6B7EAlylZh7kQVoRSEq1VVfHrtNZLyDdveCiu2WNDZd2NohtDuXcCqT
 QuSebYphS8Zf1CC1f+bkf3wkryfxfJZCj9LlhBpC/BBfcrDhQGJ1eW/By6qu1tkify4xYa16ztU
 Wy9X1Fv0BKAMJpnQV+XROIBzes423sf6T5MybR/s3nkpnhm0NeVWGoLh1AbRXCCRo++QWRQ/ocm
 LQl9px7SgNZgxg8OLIUIJfdxEQjBeoeMqnw00QkgMZaS0DaOj/wQgVssyHCuSXN7b5ZDsz4dBRl
 yJuW2AjhbhfuFzFvxdg==
X-Proofpoint-ORIG-GUID: YEVwnRwy_uyQNKzZ_IOR1-Do0FjgIzi3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150044



On 12/3/2026 5:57 PM, Konrad Dybcio wrote:

Hi Konrad,

> [...]
> 
>> +	sound {
>> +		compatible = "qcom,qcs8300-draco-sndcard";
>> +		model = "MONACO_DRACO_EVK";
>> +		pinctrl-names = "default";
>> +		pinctrl-0 = <&mi2s_mclk_a>, <&mi2s2_data0>, <&mi2s2_data1>,
>> +			    <&mi2s2_sck>, <&mi2s2_ws>;
> property-n
> property-names
> 
> in this order, file-wide, please

sure will fix order as mentioned above, across the file

> 
> [...]
> 
>> +&soc {
>> +	lpass_va_macro: codec@33F0000 {
>> +		compatible = "qcom,sc7280-lpass-va-macro";
>> +		reg = <0 0x33F0000 0 0x1000>;
> I am not reviewing this further.

codec@33F0000 will be changed to codec@33f0000
[reg = <0 0x33F0000 0 0x1000>] will be fixed to use 0x0
lpass_tlmm node will also be fixed to referencially redefine rather then 
overwrite

Thanks
Karthik S
