Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813434;
	b=vnSKEVn7csv9cnTaNQw4x4dBJBUqI357RX3J7i6rYO2iCvkF5tfujAKYvMYdPxfvWi3H
	 P3SSjNJNuQI/M1oqIM/fTxMXwNmSPj/yiz+DZBAaLgNnrDK2VKo/3BwxswT9TEs3gOoGC
	 lPotyjxJn0/n7wEvlKVyNQD5JxudnaX1bhB1KzO8DCnNgYQgOlv+HXss0aoN0YJVS0bIc
	 3A4z+6cqVLPnRWqHhRVCsHykLonptZF5e+pbUWou++8SGawznIuCgjH8/sr6JZpz2IVSB
	 vaqzAa6LmdVG9yEr8/7FfXrxpNtDpq7x0VWx0EyL+vTielITxXMll/xrNMqZ4IHEN9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813434;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9ltzj9JgYXLGFWm6/5Zo1G0bIMb+V/3cN6bDOxktkvY=;
	b=LEAHMa9Ylz71m7xL7G3Xq1akG40dPyGggLtaEJ3P6pSyr9oAQYVsM17GfeXnQM3r+LjA
	 slLBpOGvDfzxsQuVviCEqEGnGk0lhBFvGvYDqz7t3jvZc3MRq3Vhvp4YriS5iLt3iS1bl
	 P43HQC6kg4yOxcuSzxHXC0huEPtr8dbN5kPT4d2FprLw9Qs0vhbFrdVbsxnBRfq7jr8ls
	 vx6JPvUwGSKzX/RyBT8VJ0UBISPKPdm9VMdRBY9KbPRPokZjeaI1PkAv5tkVEgATY2ElR
	 9Pb2r7S5WCZ9veBhCesHpqFacpWCuF+QRpBukH6asZHSs3+mgJ+F6DvSpW0nxgE9FSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BJwO2TYV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3d2cQ+u;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4EC606A336
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4EC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BJwO2TYV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3d2cQ+u
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASYgf1407353
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 10:50:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9ltzj9JgYXLGFWm6/5Zo1G0bIMb+V/3cN6bDOxktkvY=; b=BJwO2TYV+M0mO/5D
	c/pNc5rqPzC2YpNu51LZHd6jR/wguU/UIXR5/BQypAwj3b7GSX5TymrHDYeY2/+D
	bpQKcXpsoeoc46mLvY29qYh20flVUV1eIzYwYZCwEdPsdfoRSzxA15S6zjTo/veR
	LLx9uJfiCfxEwVhKdgi/5JZ+dyeaD20BX9SYhyqsenLwV3QcuOFvITjgVEoDUChu
	kp0tyWRfPLcaGIUVdkQJcx4OR5yE1ptbhpfkhfz9VB3dx9PnHrKyfTzVMYYE+CJz
	gliFG+bqNWvJi3YXYpUXcO4xxGgApCeyL1z6X0sbfQ26QFnUpImsDbCaXmGj91M9
	/B+bcA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresb1fg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 10:50:32 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536540909e5so1843311cf.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 02:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796813431; x=1797418231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ltzj9JgYXLGFWm6/5Zo1G0bIMb+V/3cN6bDOxktkvY=;
        b=X3d2cQ+u8BcB4rA0S1vLU4akTsWtDdkfTYIJjSxzydiA9aC8kT3FxxISHgdPDaf/aA
         GN3Vk3Dh8ilXeRk9zKVfD2SMmkMktlbOzz0nO8iEUWuo29KVVWe5Ae3nkhMjzy3H0dPg
         1nC/8204w/cciJHlmxnL+G3+jBTnyGBHCwJW1tGX4dMktd16O2IN+b9AOtSRSOGMGi3c
         qp5MWvGf9L2BdJ9H6TVhh8zrsZW4N4pu++gibwfB+q97TQnKWHMNafVDumms32l+WUhi
         16S8mratCiS3uAUeuAjgyoHDwVoYgJaxiXxO7oVa9wlsXWgZS3h8LseLUtqzXuwcDCsW
         hU0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813431; x=1797418231;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ltzj9JgYXLGFWm6/5Zo1G0bIMb+V/3cN6bDOxktkvY=;
        b=ss5o8ZdiQtwJHg7aKPwdqS6qx5BSuoczX2+ozEdVO5yKCXk3626WP++fr2ahpWLTCf
         6OfnXNBdrhWSltTYkohX4J6edrjX8UnpZ+dPj1sUIwyJMa4WY6CiLQlNMnYiFpNpnMmH
         7nM2wIbwYH/zhxVHlBHTbbtCaf8dNctnVsMaP17KAyuxpTpYpI0dd3UJP86JvYl4OqyY
         lL49s2VjFpMHfe5PH/wum+jKT1n4EM4XpNjyAvQfCXnHothPzqWDzvChvmPixAG6Fgrs
         kxtAKcnwZTUwhAufW5Wu3ZnQW5tdc1N8Y+xNX3zWbZ6K1BNnYmJcJV4UCvupUPqEqUWe
         l/nQ==
X-Forwarded-Encrypted: i=1; AL+hErGRE/gZcswSrh+4iSZRmBnJV0178os03lmTfZl0xmk7G4jkquwQEcBh5tY0GEZq2CKexUyA6+EiqNR0@vger.kernel.org
X-Gm-Message-State: APuU4Z/x2FlKbJDjsbQIeQ+FTvpgo1qTDRqBLToOrW4rRSiE/xG6aF8W
	NlHJomBHArJQMa+Ecj7YmQ/SoXK5ymr+bvq/55/rWbuZAb6fbfunjUHljuJGBMDGfTEtzHi1WH2
	JNPQTLditbRUVjhJ2SvVYx8ZZ12KZJWI8oqA8Hs29cMxyqKQE/iQbX0AF6PiRb1ORJCrMDudA
X-Gm-Gg: AZFdTZc8lutNuIXjXqixm7dmHh1GpLGXUPFYUeYY43HZyKwPnkmctS36khvILsYk11R
	5iUL0cYiDfZ7sCgohkEWHS50PyOqwDgXEktWiWlTnTNosA3niuw4guigMOKJ9JoQyhIB3Ok2X7D
	9C1W/UgrK8KNg3LpGibpVtJB01hDaEooVmVPavNsOVO8gfnE1epgZsvWUYwrkQ5bmEwCAY03Xgs
	+KG58DOJgVsZ3/3BnNWkFDzkittAsdUaA2twIvcv1mnxCsry5Hb6gAfcSdhfW0lUyhxqJQMP9G9
	amH5sKKU/F7M/Thcg4ocqqVqyuXzReujlN5939WFWV/hWd6RAS/PEmCnr/biHsnnAn2N8ld3kjB
	y1GOzA4QYEsRdMRVXSEqVeEUEx/wF5u7s/gfwP7rEUBSoStUNeBljWfVyBXP5u7r9KA6DOQ==
X-Received: by 2002:a05:622a:7a0c:b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55e84fc5912mr11973921cf.2.1796813431350;
        Wed, 09 Dec 2026 02:50:31 -0800 (PST)
X-Received: by 2002:a05:622a:7a0c:b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55e84fc5912mr11973521cf.2.1796813430734;
        Wed, 09 Dec 2026 02:50:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7a18sm68928066b.29.2026.12.09.02.50.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:50:29 -0800 (PST)
Message-ID: <6f100f27-7307-4fba-af52-dc9e3b2f285b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:50:25 +0100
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
Subject: Re: [PATCH v2 2/3] arm64: dts: qcom: sm8150: Add BWMON nodes
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261207183918.284220-1-val@packett.cool>
 <20261207183918.284220-3-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207183918.284220-3-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX7J8qjN48OSJD
 7cAiMwsZNLba2b19nOq678qj2fJB4vs8Ubjt8UBmce33Myc6xY+tNkTdKtobFeaASBlZdLF02Q0
 G6Fk+4UNSeDmSrvQcB/vYD4p/TLNUkQ=
X-Proofpoint-ORIG-GUID: zVjCWdcSVu5QMItjSLlrOMzVGA_dO0bh
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b193278 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=jTyTHdmRRXAO-zSSZMoA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX5HwLl+g587Pe
 WF9m2VkZr9BGgJf6zfTren2QjVMwP2tawYidnE/VPhbSquD1WTGuhPiqrMbo+PIcKsuRFL9JZZq
 YbKtmH43WV4Oyw9QmdWIdd2732J0n/PcAAQxt7/YNcgAYT3bdrXOWpe1d/HcQJDa15cY514Qwb8
 A7r3SWbk2QxPox1v3xO6/ZcdmkX5jAcftFfdZqiR33hK2uNVtZ1i0CnrJ6lPsqVhuNMPS0K9xe5
 7pXouEiiNt1iJa5kfu3mmjkCk7Gsv5jTTFWbRcgvslLFjmkI2GwLBm2IOw2K8G3M/IlwWTxCSAW
 +oaJL4+LPDQfOrSrYdOsPlPviRXdeViOgserEnRN8QtNNSacVCMvKuSeGAhgVri7EkV6YEjN9ty
 Lj76Cvnj9qzmAWJbwaxGY/2gQenersUa6ZkdiIngEabFzkVDp2pJ3xSANWPwOz5CEZgcUNKBua8
 lnsvzwBczKTU/+8Iw0Q==
X-Proofpoint-GUID: zVjCWdcSVu5QMItjSLlrOMzVGA_dO0bh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090039

On 12/7/26 7:39 PM, Val Packett wrote:
> Add the CPU and LLCC BWMONs (skip the NPU ones for now) on sm8150.
> 
> The OPP table is derived from downstream sm8150.dtsi/sdmshrike.dtsi.
> 
> While here, fix sorting order on the LLCC itself.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
