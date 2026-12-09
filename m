Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810768;
	b=0bIwMu28/NCwm0i+I9kpj/r0rDq1Q1690l1ky5gr2oBlNc2qNoUy4ecbWhownqk+cf6z
	 s4+hKbCSJ7dV9NbJFpqZBj2ybdoa1xgX/YR4YcybTyANg9pubRINQ2oEeYvhYxlAY5too
	 RGc52+N4y4r03e4uMrTg/RJNnj0F1oaXqIUmBrQ4SSNdR1sXarI00H2Gj33AU7mIhzdsA
	 9ZZX21ppfvznjehG3CS+CZWM5g6g0dY8k3Qvcu4SEG+pp/OmhhfnTueE1hATyFiDc9Yvm
	 Fly5m+aq7+T2bbzg8GhA1A/EyHfM6QKr4dNNSoHMnEYYZo7syNbyvPSm5PlitvNRR1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a8A7JF/YQQhX6FOx6doletRAG3CqwKoHw1S1tWJXDW4=;
	b=QDdEC7vk2UMGeKKR30WSAqmogaJCNs/OLD5YF2forK6rEfOWkKjgkb4RFKd984V4pSBR
	 J9OzjW9GXsQKwbPmlQJXkuRbAO/13o0vb4wSrrm6UU9JoQQBI8NVx7zh8hj2+HhhDG/Ds
	 xpivLEW8eV/6z+AvIzWEjUQzSxIjHq5nUGSVfqZnB0wsQDpYupdWMAeJ/GW9X89KU4OAZ
	 bccRaRDY4mc5GcWavidMT0FDCaRWDFToUPOkgdhdSRWQ9S5bU9gT89/ULQ3nMgtxS+hCL
	 cDFwSjeiHFUjg68hF/zTNd+aDglg6MuabaRKiazTwwm4XK0zAJJxI2CSRxFkvPiILOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHPzVMog;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="M/5zHDqm";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 436E1606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 436E1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHPzVMog;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M/5zHDqm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97avFx2697894
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 10:06:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a8A7JF/YQQhX6FOx6doletRAG3CqwKoHw1S1tWJXDW4=; b=FHPzVMogq+mkWBKl
	7yjVmYDideIQYGQf+nEu9FsgQHNstKJeFbnAKQACVHp7ZaD5oBsjd8P+2hHlXdst
	+X0d52Jnnue8x2kpiNEbjZ1ic1bjrcznSYtSUrrvsMwe2gkWobby4g2PnU0yhvfE
	id64GtTYQ4MzF1wuuHD9JRXEJu53LYz5X/JNwsXQrPQ1dpZZOKI7mv6J2VO3+Mz3
	ULEY/A7NfYUJPiG/3VWUUcJsSlBDKhnRPyCqn6eSH9JilT/YS+JySwnJKoRDzkyw
	c9r+lJOmtWsMk1X5fL2Cn+Z1pP2mhY6UGY3aWq20lL7JRdI1X+GATV81rFHOF3n2
	KDX7bw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173rwvv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 10:06:06 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4cd0f130bso165674a91.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 02:06:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810765; x=1797415565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a8A7JF/YQQhX6FOx6doletRAG3CqwKoHw1S1tWJXDW4=;
        b=M/5zHDqmv+uydemzGFl6zlU0HnyIudYmIMBBHkv1uqjMxVuabR3e2DGk4Ltp/+u+MH
         PtsD3Ckl+hFB2Zib770LkaOtHw1APAlhQ8BPS3+RNAYneuF3yFwX/CuHtfDfFiD20f4K
         4btPW51T1JuXtKUgx0nfpDdYCPlMINmHfKCqFHb/2v8LDOHrKVpKOaC4HH7PXT1K6H3V
         vZI3LTDlL1h+Wbcr73NKhjxITUY9VNZ1NKHyI40sK9qbN/JtpUbajYkTRalFJxEHx/aJ
         7YGJA+LKOWZf0gfIUaDh8rsfKnNWwRKFpdt4dQt1GbPNF86UV1X3Yb+8DCD2y8RRR9oU
         rvIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810765; x=1797415565;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a8A7JF/YQQhX6FOx6doletRAG3CqwKoHw1S1tWJXDW4=;
        b=X8B2zwt7oLWhBedLbO4qa9tWMKahJS6PnW3an2lKZD4dLz0xepzLvON261p55JOLOH
         ZAULm1zAnKfB5uuH1s1qRwMT7nsAhJOzPTKSRypYpqRJx2Hxu5fHoJ9EvO8y4qP5rZm7
         j0YbzZiW4+fZIcryUgVvh2oXCes8ZwoqsJMituhUcAPyrO9KyT1CxKLxhDR5FOtO1WSg
         iT8hGIfr6reCcvVLAa5imnfgBFahWP/IFHLvzIX1YcG8ctnkzXYPEYxFP2qVomr0Pvv0
         P8UB1VyMrx3QhqOEy5L4FFKOyB/wfHsmHEP+Dvif/edARvOeFhxds318PEuNF01TUOdN
         RWSg==
X-Forwarded-Encrypted: i=1; AL+hErGzg2wBEp4yPPfDuls7kbzvy6FLQqyEWnGz2qGQTgVkV0J+e/UlbQ+CiSUFfHkL9xwAQu11l0+9RX5m@vger.kernel.org
X-Gm-Message-State: AB4q+uFw3jjytcmG0T23VxQFH71llzY/dPTZ+rswPAV/DJUzevQQnLw4
	2eCTr8dNA7CiTvhaxOYYfKkH0dngKNRuccO+0OUoHyg/4Wxr8OIQlTALMSyNHizGO/sKE4fTAtN
	iJRj25qzUEEMlQLCFuG3Xx6Y4Y+FdlF/p20rxlAIZeZ4damjMtT47v5sYoSBjAx5g
X-Gm-Gg: AZFdTZcDVFc3snINdEfZ6qVBS2YdIepd2bJWA6ITuWDE+58dBdBLz3kZ/gjM3HuTk5s
	GG5FKwmNkfKWg50jAX6UpGc62/ib8NX0x5T15i2o6OkZv01Jy0XommdA3Pd2me0xv/r1obJ4Y7L
	/bgsyihaxwaVRTado+4jgTBHjv0rvDVWOENMY0zZUqO5mtOOETnxJxOtoVinYAiDLkWPMR37J7q
	gwSrSeankjsQ8DfHETvlGI5UbUtxncxgU7h3CnQsWHn0L4+ZIJpqzXDdywbzZLA9i+MLPxZBJ+Y
	yruOXI621/5QXqYmsEoNZ5rkql8sWv9+uyO9IaL21iitBF7a112mnZOWOeOsDzBw4BQUWGzpFJe
	7KRLX8rNqYubU6JATqXXhiJpsu1MQsPmWxjiMUzzqDTtclCt/Mv7Ko3qciS8bQSBugTXxupRs
X-Received: by 2002:a17:90b:1dcf:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3b87f8e4a55mr1649444a91.1.1796810765162;
        Wed, 09 Dec 2026 02:06:05 -0800 (PST)
X-Received: by 2002:a17:90b:1dcf:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3b87f8e4a55mr1649394a91.1.1796810764578;
        Wed, 09 Dec 2026 02:06:04 -0800 (PST)
Received: from [10.231.195.100] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8845fa47csm1526705a91.9.2026.12.09.02.06.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:06:04 -0800 (PST)
Message-ID: <8b84590f-037f-4320-bbb5-1570064d2530@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 18:05:59 +0800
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur-crd: Use pcie-m2-e-connector for
 Wi-Fi/BT
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
 <8a8944b0-c651-45dd-a63c-f171970edcf5@oss.qualcomm.com>
Content-Language: en-US
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
In-Reply-To: <8a8944b0-c651-45dd-a63c-f171970edcf5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 93iThJvN_ZP1VI48RJmuqJowa68TOksX
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b19280e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=qkkIkbpcUO1qd_x5zF8A:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX6IxXVTR1UtbI
 N4vfXjiTMwj22TiVlXX9BdYNzu8/1/5OP3xmBnnpRp0HEjxnZfIfFFJ+4mdxh+7iXlUuBKN1Fls
 ekAVd33ei5br8VzkKlJTFM54L1Y3tyc=
X-Proofpoint-ORIG-GUID: 93iThJvN_ZP1VI48RJmuqJowa68TOksX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX7sHpEEi+Y5cN
 qg69ODAjoCZtcwoVFUlBM8JqN61ECUaAR/ofqa/cyHvDQrghDSJ57HHFp2PxQJ/542WtCsp/bQm
 s3VP7wJEzA4O5jpwqus+ry3/D68Wq1XxzI0IOBN8+80A0CxJfSqhcYTexQQUnqVIWDZzVTHqChh
 4dTD94ZBig9RFvYd0AFBtz9nouRV0zprBTwbN5n+fT7iTFoSMSMc+A6tSyhfjFYOSFcTg3PEATq
 4GNrCThGX3Fm9oQOrOx+EH++REss+mi72NG0sXcN1xC7nnwCVRT+IQoP6HoAhNgx7aMjGzrsQrh
 ELhv5zKoE6qzbk4rZY0OxT0QzG9XCDGFUPxk51GC0Hi7L7K+cBnXe5jLKOxogvnt02AghMWGQ2s
 zP5sKOIDlhxOOcaWC1qMxB0dCc/NbYIkABY92x2+S/0cPdafABEfPmuAqVKvWVcXhuriex41xY0
 OydhTKeTmP0C77w32uw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090037

On 12/9/2026 6:00 PM, Konrad Dybcio wrote:
>> diff --git a/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
>> new file mode 100644
>> index 000000000000..f1a689761993
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
>> @@ -0,0 +1,75 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +/*
>> + * Glymur CRD and most of its derived boards attach Wi-Fi/BT through an M.2
>> + * Key E slot. Switch the DT configuration from the fixed "qcom,wcn*-pmu" to
>> + * the dedicated "pcie-m2-e-connector". Include this file if more types of
>> + * M.2 cards may be attached.
> I see why you'd want to do this, but let's just contain this to the
> CRD DTSI, as deleting and rewriting nodes like this is very fragile
> and the savings aren't great

will do it in v2.
thank you for code review.
