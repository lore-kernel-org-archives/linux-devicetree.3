Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845649;
	b=g7N83GPMLhX9E8FpeKdn2LVRePRh3xxAnvuxQFKRMx1O/i8Phv98jwAegQ77tJQa0/DO
	 tHp+AWIPXMmierZAZcXCEn+wjPekTJTR1vFbJdAUKthwECFoonDRf8l+S2TTHQwclNNCQ
	 obKNnjsUaWjdocSLiU7zPEr+VQrjQozarPVC/CE9gY33FTIgLPQq62NYiLgyg9zIKOqz2
	 ws4Vhohhegv+2PZjWjI7Bx3yFG4/fYSR1MkHpMynx3R9v5aasDTnMNXfq10ahdT2OjcXo
	 6gPcEidMfuMzFVgCEQy4AJ7fBvjChb7RUvPKGRQzDahWytlJm2B3scO8eDXkUbQY03w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=quRD5woKCA5BHzd8qMv3FA2izuGDjNov7EIxjnld7Vs=;
	b=ksdfinHeHilD9hTZWLoU40Iv3zBZ/mlpRnXW5tyv4C8nJ+wE47RovaxZf/0OziJuzpJX
	 az+0MRqfrOD6bRQoKhvOm5m9mXtKP22yF/Rl6PJsz/8AYNpNP92HiKFf6Gzmh94WZorFr
	 XBe/6sRwzY+SS8XKsXTRy3RlEpFesb8i82KQR/kfQrnsysCLapLuW1yf05v1mSJ9DHh/Q
	 7/4CjISENS9qpe6iGSlRhZK725YGKQdxQ6lLzSypDyT6VwSHttJ4Bdd0kPZSp0NVvp4Dx
	 4V65O1u1AhbzgP+oAqsL+eeAPmHXyqsq+Re3dxUBqOuFXbSOjPp/f5+h5AbPgzPxraA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J2pGEYO3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0h22PM9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47040606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47040606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J2pGEYO3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0h22PM9
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7patj2961481
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:34:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	quRD5woKCA5BHzd8qMv3FA2izuGDjNov7EIxjnld7Vs=; b=J2pGEYO3n9TAE52F
	jFgfwdOjeJH92TsX8H7B9MihugfgOUFI5Z20cHlqEDYXglawU37zoghk5pDGt9cU
	OMHqQScRNV9h1NgCWBtzogYchjlXaXEojskn6Ze9MxuoyFSszev1qQKyTUHRNRDg
	GgeJ8+DaXAodWKciMA3t4vaeqk5znhnVY+UmyIEvWr19eE6JkpvoHx3VxC6bxyN5
	7ftluZaXxFuhV/ajRdc66ZzKnjI68103YyNxXCLxBzsshOL7zPsI18ycbfGQY/zg
	j4yhQnt/uCJR168nXMNC6USGOx29oRlbcPBuiSQ+uuQO47gOvN0zrYGrI2MuQ3fn
	ySAAdA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hwpef-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:34:08 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9533f80dad2so9760285a.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:34:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845647; x=1798450447; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quRD5woKCA5BHzd8qMv3FA2izuGDjNov7EIxjnld7Vs=;
        b=e0h22PM9m0J912FRa4oLZRZGFlaL05qSHdAK8gCQmbcBHMg1s9zeAZ1o8dWtNRhvMf
         h34L29VNG1H8ImCQIc6QSdwnnvRappgAeM3cqzs1EwnK4+xcT8cOsyZH7+QnUIZuSrRW
         D2uU9EVhAQHomN7cf10k+QYrMfakIJi0zqo0tjF1ss19ZzBVQdInXt86K4bW+5UvbHup
         WO8mTGrtwR0uchV9+qYfPCZh2eS6kwphnC5QDaV8uiaLbcA8RSjt9GSwcehuv8f6MNHh
         N/QMDOA/ft00Pdi4b7xxwlyOmKYo+EuorOki8pFgfbG/aHmLTM4llxNhsf5yKnKjUeqA
         Nfgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845647; x=1798450447;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quRD5woKCA5BHzd8qMv3FA2izuGDjNov7EIxjnld7Vs=;
        b=hH0zTdiRT76C32hqSZHZwdkxUysl/9LVwOE3XBUhQDHSbNZOezgtz5hEDwX63QLPCD
         i18BjbPN7fX/XCzLV2p/Qp+3pQA3xIX2wH4qIutkgu4J8RiEZhsqMHoeKUWnyhO8S1cW
         BMW8Fh3+rC6vyeAVd0nICOwFNh5atVUX8HY7adpT6Enfe4rCH48MCJuRLYqIPklY+FP6
         3G5t7FDvOY+6kll8HUN3IZ7mQHi+ndOxynLFaKGSshKDikpaaRkg3LdiCCPexuT0hnDr
         No4fdwNgrIvPYaY5JQCy2w+bLTFX2PSGiFRZGD8NTcxT7yzNPq7NOqojaiVX3O5NzhBO
         T7OA==
X-Forwarded-Encrypted: i=1; AL+hErGsH9pLWKN/06CAvf7N8aDv1h//KG61L7QuNDHgyy2FDdir2kGxv1LP/OFW6y+7MOGNchC58MfANKOB@vger.kernel.org
X-Gm-Message-State: AB4q+uFSLa4S7p1LltVkIxa25+Dj7W9BYyO5n4GgPKC1tvlOleJHz90R
	Ls27yzCOpu4iQz2mDbpcCiPwGRDtrA+WS+rucnwqasneu/1NHnQuMmuEAcnCGM1ecLbkOOTVOAX
	Vj4Pjiz7Bj7WlRVQXN6LpyT7u9vg+ShQP6XvrU9xC+Q6G7wznkP+YatH7vGWgEIgU
X-Gm-Gg: AZFdTZceJUNf4lVAtzGWhLnXPV4dZnnzDXJFA83DyoPfDLVcC8FW/PuxNuGqcTedRBP
	1JpI5tsuUg5TCEI72DRaPVWugGTNzvtibIjSLu3Im/kUurze74ExR1/19wUlffb+e/zv5TsUjPY
	qxo3JR4cxVZf6P8/t8/R01MjKhuGC1Dcbt3FDdv7vx/jgldwxqf3iipfczmtId75BOzUVs7UDME
	jdZNhnmF4faMWBNNwD+TCFKVb/X3kKX8jQBqQfpdmiHbWj2x9br9BlNBuxUB12KZzfzLAl0H3lN
	OL7w5sVw0X2/BnKVjXky052u8Z8AiB6iJgqkNcnMZA2Mba6UVIMLJua+Al7+EtF2QnWzWgiIJM3
	jkcElKDlH6GGz6xkvmw2h4v71CxL+hDDHvGREOdYOmI1l3fGGhAzijhsW9ESOh/fPDtz8qMDdpq
	KPpXiA4w==
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr123965491cf.1.1797845647591;
        Mon, 21 Dec 2026 01:34:07 -0800 (PST)
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr123965131cf.1.1797845647136;
        Mon, 21 Dec 2026 01:34:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de39sm163076766b.73.2026.12.21.01.34.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:34:06 -0800 (PST)
Message-ID: <97a6a70e-1131-4041-93b3-6ae763c53a14@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:34:03 +0100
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
Subject: Re: [PATCH v2] ARM: dts: qcom: msm8974-hammerhead: Fix the IMU mount
 matrix
To: emcp@enser.io, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Luca Weiss <luca@lucaweiss.eu>
References: <20261221-b4-hammerhead-imu-mount-matrix-v2-1-36ae38048f22@enser.io>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221-b4-hammerhead-imu-mount-matrix-v2-1-36ae38048f22@enser.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: D3kmwg93OVuW9o1V3M9OdzP9fYS6pvJj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX4ltPGJ+yuMQA
 Z2i8bbosH+ak3hezjh7akNfiqmAZJjBkMNxDwoZYO9StnpqEQoWONeBPGIlTPeL78lXDSY99MlP
 7nuUCKmlqKe3kb+1TsVcCeHfIF5i9OY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX76B+kQDGi8F/
 4g7BbVZ015LFRE8053uZ07fKR0KgE2ibkakE0/a/4RN43FiRjrzQlf6BiB5yKMGPZCScAcG2Asx
 VR4dQgU63VU4LFGil4MW++DLzQvO4zrUmHcJC8wLUglLCrPfrCQW2xIBHkDBS0UEtasH0m730Sr
 0Sbcwxs/bqFt5zJ5VHFDGKZhSAZLTRUaCaukIr9ikKov1j6WtWk1VcpmwfjYSbAx15OKeeJRC6H
 dPT3BHq6AU89UHat57JwpAlxLKIS/RenIGzFoJy3vblKaDK1z5M01FnNhbWsoSo7i7n0xGLAFX9
 GuG6dKuEv2zCc5VWDn5XRXC3FSRHFQOidfrj2oXgbqo7EQq2p5AgZe4vqmkLIOiQ0l6Y2N2ERd3
 FUM4EtUF7DpgVg/UEIaKrflOchDYZF5sxXtvBDthsFNy17LbB8lQ2c7xp4m2Ekl5SNmLoUQPNqf
 UuVKqgbz7VOOH+M0EQA==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28f290 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=qYO4zHMerp9Cm0pJfPMA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: D3kmwg93OVuW9o1V3M9OdzP9fYS6pvJj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/21/26 8:49 AM, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> The MPU6515 mount matrix is the negative of the axis mapping in LG's
> hammerhead device tree:
> 
> 	axis_map_x = <1>; axis_map_y = <0>; axis_map_z = <2>;
> 	negate_x = <0>;   negate_y = <0>;   negate_z = <1>;
> 
> that is x = y_raw, y = x_raw, z = -z_raw, while the current matrix
> gives x = -y_raw, y = -x_raw, z = z_raw. With every axis inverted, a
> phone lying face up reads -1 g on z, and one held upright in portrait
> reads -1 g on y, so userspace rotates the screen to 180 degrees when
> the phone is held normally.
> 
> The current matrix also has determinant -1, a reflection, which no
> physical mounting can produce. The vendor mapping is a rotation and
> gives +1 g out of the screen when lying face up, as
> Documentation/devicetree/bindings/iio/mount-matrix.txt expects.
> 
> Tested on a Nexus 5 running a 6.16-based kernel with only the matrix
> changed in its DTB. With the matrix applied, the accelerometer reads
> +9.7 m/s^2 on y held upright, +9.7 and -9.7 on x held sideways, and
> +9.4 to +10.0 on z lying face up, and the screen is rotated correctly
> in each case. With the old matrix, portrait is shown upside down.
> 
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.

Same as on the other patch

Konrad
