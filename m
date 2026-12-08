Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736028;
	b=eTsP3QIVicRWyec1HEYkE3jrz2IHONPuv7zX0mdJ5rMYFvJv57CRu7OfmDgtvIlJrhBn
	 wTrS0Fe7WzozH3NQIH9T3jEF6tuiUyKmtvCWrXaaFa6bE5N1QkCe9oTY9rcL+r8CZTfbr
	 GYcekFvZkyDX+2jG3Wgg9WvNmrVBg8oJv0mZLHkK90uLYaInQgctw9M/nkhUndws6mGm0
	 KESKA0Dz7CvEJv22oEjve5ww31MbYHmXbIRsSzk3JD+mcYg6DeXcYWmLEAfn0iV0uHjld
	 qVWdaasKHrktInBHbbqVpL4YBjVtbGpPOhPpk5Jf9xYRuvq3meDMv40jazyrdcq4zEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736028;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fl9l9oT9Ftqp+X7mmuYjcnO/xHnZHVtUj4+4GYrfGSg=;
	b=4OjaLHRRxIc9WDWX3nIEYlOX69waMC13rHR1pqVPTeUMAF093CIO42sKCHUggbctyq+Z
	 JIBpT1zut/MPrXU4JIdVG7nJXpDVjUlWULNupQdd1iHywSmes9itgPmv5TIP8HgZbmauS
	 ASrAG8hl2j8Gc8Ascjg1nhc4r0L5trl+heHssi2IOayb0N1tiAGt7ADnUsudqprs8EOXu
	 vtKcz9xdzfShKy7+CmtMy1hraPsAanOWfmQoWoopxcmw/aAbE2whjvMqsed1AxEexeX2z
	 ELKhZNp31gL6NI6hkjcl6sdkWQ2dlbMlZkyi5yIQJIupp+wZK7tnc858/cW5+IAHP0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRBH0Dsc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ey6nKka9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69252606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69252606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRBH0Dsc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ey6nKka9
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBRVk2220063
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 13:20:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fl9l9oT9Ftqp+X7mmuYjcnO/xHnZHVtUj4+4GYrfGSg=; b=jRBH0DscN3MBLKs2
	8sVRkIjBRrsHcRehZjh/Lmc+/RBHoeYd9Fp/FqC/cNRFoR5AAX5pPH0U0FVNYw+R
	bKxQ1tPKghJ/opMeCj7sdXnH+RD6tUYTsnMNPVh8SUgn3bTKVrv7P8f5Ox8ZFSdy
	26MIpOONnPOqDISCw0qDDJf7d3cVSD/em7Ejz3Jaa+0CY8ytS8RWYu5UBn9bloxI
	o3IOhYQ2PD3mdDgOE0O00WhLbWE5RSdWx+aZi3ZURAL1ask/QCKnjpl+7U8K0wyj
	HOlDNcEMU/uvhaYuq5MHNJFG4aCsMTXw34x/iqr3v/0sStsK1QfSib3Z4SEGby8y
	PieszQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp97ju-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 13:20:27 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9212d968d19so85895346d6.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:20:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796736027; x=1797340827; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Fl9l9oT9Ftqp+X7mmuYjcnO/xHnZHVtUj4+4GYrfGSg=;
        b=ey6nKka9KP0eXA1VnA/tfjotZw/dL4SCnONfxifZlQetmTYByiXLhXXQ2+tVXlnJQ9
         ETsDFFspFjEuKrONgYUGO0NhF4O9H8B/eAIdQ7cc7CKfY+pZpb1twgGw3qQ1993stBTC
         VLGMyR27Krc+KcJjn7NIKeWI4RLWpMvMdrBX0kpzQugJ2B7wuD4voOgV2OKcC6nlGahK
         PIBZfedWHziUPKFGsXqckHkxK/KiWoEi2n1nadY8Cpc3bYCP9x6y/wr6Ut13locg4ncG
         ya0QUOP+Sx44ZN8Q9DjFWfmGA6GhIckdk7GAHoYrGu3FhKirZxnqQpZlZAZQC9Zf/fd1
         +hZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736027; x=1797340827;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fl9l9oT9Ftqp+X7mmuYjcnO/xHnZHVtUj4+4GYrfGSg=;
        b=YAod6xD+N5bW18FUnV0FscJax6gPaYbH/MlRRhSzjoNfluJvZYoQX2Vqnu8LV/114+
         /HcsNzsyIAx6PK6TDcmGV1hLIgLyRonFBealWEEygy/dEprZBTBrT2KBjB/fZWjRmlTQ
         W9aQnnFZlpkW1hQ9xAVouDSZJy3J1gCVCiH4MwuJV+wCTgcSPeUF44h7XugyxXZFWR6u
         sfn6Ki1dXFMFmRTzuZp2htyf+4K99VODojfRg9RMw0cvWPIsCJB09/sNWHxxTXciva4J
         2JL8WYwACVESyUGRemvhRrS9Rgyc1cYPbMZkdutJM1xqGKNtbAsUv2MJVSpooNVPMmIS
         q18A==
X-Forwarded-Encrypted: i=1; AL+hErHd6bG3hMYfH7xK2x8qr530ootvwuY/8L0jZmiu89Gkhv2jecOj8ZcRx10oYTUQLH4jKN0ObXpe8H26@vger.kernel.org
X-Gm-Message-State: AB4q+uEkSDUhewYTKMMBIkCYsRrx9VtEdgqp8m2T9hwv4/MxBBgX3vZY
	gCUZcJPTK9O4Lj33Zr56U+kXVZUzz1Kj2yoAUv1ID61BCOEpkFwB1KEeNBCm7VN1ierJTgjvqOd
	NO1s8HG4enOjRdH6hvI6o7jdItaz7+/MI1WxfMyWawk08q9jXt9unHpebbWNbN+bS
X-Gm-Gg: AZFdTZfR3qmTPggWzum940yd5FKNzUa73ul2KeXewE1d60hQNsWktgvndB2nkj+8T1h
	c6rwkRQBIQp7yA1Hmq89O/OO0Mg1q76qYSnifhLTl0P3HOFEJhPPYtl487M2R7ryOE9J0kJx6+s
	5AuDbWMmSgfyoa8x2ypsFXblVn2Hb1JXSPmlKyV3X7rqTlrEWXYbXWXpmDzspMxMaCfQdJDYubD
	9e0NcnsrLjUWeBKi58QIoT36sXiPl3FRMMIQH4oXiM6B1e58/Dey13vrGB6C9zBLt2iWXZe0kSi
	jUwTDZUzWm9b2QHMGoTr8vv10bxY+ZVXefB/3i+2Ct4XKf9BnVBrzeDrYmbbi8lnFdcLdWSZX3Q
	bCim6CQZ9+5/tHc68f/ZDGp95dy9g+0fE/P8foskPmecpIWLZ18rhuqjm0rZekY8vFhK911qLI7
	wRLPbY8ZAEEdOlSGgNXALcCKoMqfFEUxdU7Lk=
X-Received: by 2002:a05:6214:238b:b0:921:decb:27bc with SMTP id 6a1803df08f44-921e2453904mr188092766d6.10.1796736026324;
        Tue, 08 Dec 2026 05:20:26 -0800 (PST)
X-Received: by 2002:a05:6214:238b:b0:921:decb:27bc with SMTP id 6a1803df08f44-921e2453904mr188092106d6.10.1796736025657;
        Tue, 08 Dec 2026 05:20:25 -0800 (PST)
Received: from [10.111.160.67] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a0d57sm115110786d6.32.2026.12.08.05.20.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:20:24 -0800 (PST)
Message-ID: <d2f33f3f-b586-4288-9cea-f0acc671f39d@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 21:20:18 +0800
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
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block
 definition
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
 <23a31075-d436-4ee3-8733-9b32ff8644f8@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <23a31075-d436-4ee3-8733-9b32ff8644f8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX0YwSXgmMdyVA
 4PnM29NxbTAlX1kYOCqIXmtYTvYtcXa1VYsC0vT4JbR9PcBT8pYRHPLEBfjMuBI+7hh7zdvzv17
 /PCXqHyLJDQ/5tJ6llu8UPgkin4ABJo=
X-Proofpoint-GUID: QimwM46A8SX566MR5v2fkS3ByEpBCyPa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX4OTZKF5j7tT9
 WRx8ewKT7clv+8kfHNxNaIuuFFzaA0cVcpS8hrx85d2BOJy4M+ifeQCbPMDcuyWtSqOv7l6vl7H
 vO81k7uaBh8nANZLQgYpPpVMXmYysjN7NPezbYvdXR+MmVAk5/1UZWFEfs68PrYexrV8bAvxyJY
 gOhT1XBKMafxH8FqB94CCbvDhAZVH97uUKhfrt5sf/KbWw02pdRrj7w+oy4wckdptUgYeaoZwXT
 9ZF7oI7trWt9cIVuLOY4DronWyfa6YMGOUd+cho6xU3PvgqtDETC1utdndVCtiNXz91EuVg9rFF
 +F4mmgS5jDCVHBmjjLVV5HqlZE6xSK9tPZJHp23ltmtingV1RcAIl4nIw8LXS8i7gAl3Nrk0oLD
 K8xqZ4kuK9HTPn60VMyCJqRPZ6ocg2FlGLZk2xJz/owF08qQDspXyN8IrlBTNXGWl5397dF2dJO
 11zRaoloEjiAUdHGUNA==
X-Proofpoint-ORIG-GUID: QimwM46A8SX566MR5v2fkS3ByEpBCyPa
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b18041b cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=EUspDBNiAAAA:8
 a=P3iI9iZXIdoXVCZyqhsA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045



On 12/8/2026 7:52 PM, Nihal Kumar Gupta wrote:
> 
> 
> On 08-12-2026 15:53, Wenmeng Liu wrote:
>> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>>
>> Add dtsi to describe the x1e80100 CAMSS block
>>
>> 4 x CSIPHY
>> 3 x TPG
>> 2 x CSID
>> 2 x CSID Lite
>> 2 x IFE
>> 2 x IFE Lite
>>
> 
> Commit says 2 CSIDs, but DT describes CSID0-2. Should it say 3 CSIDs?
> 

I suspect this might have something to do with the VFE count, but should 
fix it anyway.

Thanks,
Wenmeng

>> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
>> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
>> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/hamoa.dtsi | 370 ++++++++++++++++++++++++++++++++++++
>>   1 file changed, 370 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
>> index bccc5781a76a5983c44a174d71e17d2ab848bbff..d941c1086c47b209dd87da1c16a61f0e676c2ea6 100644
>> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
>> @@ -668,6 +668,50 @@ smem_mem: smem@ffe00000 {
>>   		};
>>   	};
>>   
>> +	csiphy_mxc_opp_table: opp-table-mxc {
>> +		compatible = "operating-points-v2";
>> +
>> +		opp-300000000 {
>> +			opp-hz = /bits/ 64 <300000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs_d1>,
>> +					<&rpmhpd_opp_low_svs_d1>;
>> +		};
>> +
>> +		opp-400000000 {
>> +			opp-hz = /bits/ 64 <400000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs>,
>> +					<&rpmhpd_opp_low_svs>;
>> +		};
>> +
>> +		opp-480000000 {
>> +			opp-hz = /bits/ 64 <480000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs>,
>> +					<&rpmhpd_opp_low_svs>;
>> +		};
>> +	};
>> +
>> +	csiphy_mxa_opp_table: opp-table-mxa {
>> +		compatible = "operating-points-v2";
>> +
>> +		opp-300000000 {
>> +			opp-hz = /bits/ 64 <300000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs_d1>,
>> +					<&rpmhpd_opp_low_svs_d1>;
>> +		};
>> +
>> +		opp-400000000 {
>> +			opp-hz = /bits/ 64 <400000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs>,
>> +					<&rpmhpd_opp_low_svs_d1>;
>> +		};
>> +
>> +		opp-480000000 {
>> +			opp-hz = /bits/ 64 <480000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs>,
>> +					<&rpmhpd_opp_low_svs_d1>;
>> +		};
>> +	};
>> +
>>   	qup_opp_table_100mhz: opp-table-qup100mhz {
>>   		compatible = "operating-points-v2";
>>   
>> @@ -5823,6 +5867,332 @@ cci1_i2c1: i2c-bus@1 {
>>   			};
>>   		};
>>   
>> +		camss: isp@acb7000 {
>> +			compatible = "qcom,x1e80100-camss";
>> +
>> +			reg = <0 0x0acb7000 0 0x2000>,
>> +			      <0 0x0acb9000 0 0x2000>,
>> +			      <0 0x0acbb000 0 0x2000>,
>> +			      <0 0x0acc6000 0 0x1000>,
>> +			      <0 0x0acca000 0 0x1000>,
>> +			      <0 0x0acb6000 0 0x1000>,
>> +			      <0 0x0ace4000 0 0x2000>,
>> +			      <0 0x0ace6000 0 0x2000>,
>> +			      <0 0x0ace8000 0 0x2000>,
>> +			      <0 0x0acec000 0 0x2000>,
>> +			      <0 0x0acf6000 0 0x1000>,
>> +			      <0 0x0acf7000 0 0x1000>,
>> +			      <0 0x0acf8000 0 0x1000>,
>> +			      <0 0x0ac62000 0 0xf000>,
>> +			      <0 0x0ac71000 0 0xf000>,
>> +			      <0 0x0acc7000 0 0x2000>,
>> +			      <0 0x0accb000 0 0x2000>;
>> +			reg-names = "csid0",
>> +				    "csid1",
>> +				    "csid2",
>> +				    "csid_lite0",
>> +				    "csid_lite1",
>> +				    "csid_wrapper",
>> +				    "csiphy0",
>> +				    "csiphy1",
>> +				    "csiphy2",
>> +				    "csiphy4",
>> +				    "csitpg0",
>> +				    "csitpg1",
>> +				    "csitpg2",
>> +				    "vfe0",
>> +				    "vfe1",
>> +				    "vfe_lite0",
>> +				    "vfe_lite1";
> 

