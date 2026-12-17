Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500097;
	b=4+lhWTSKOgItIbPzlisIDlMrLR6vxxJUW5QxGt8kE9V3oaWp9xj7zLHnOvraKOl/Pomt
	 DrnuCODKF+nEkMNseZL2JwvbRbFC9lTRjgdusabH2FmJbpX0bnVQBhM8qxXxEFbE4jn75
	 MFbtXN3xweE+HW/RAfeKEuAxw0WQDJlDO7g7+9aK1jMiVaEJKkkPKQVmhDGciiw1FzMlA
	 V1+0fFvzhAaUKkvMyGqmZxGP9drOmZHXITJHgO2No3PGSmxFiykfC5TP2b4aF0YuQQjI6
	 4mU9W7A1CYSCh/rXS+ioBlp2ckp87XYYqWb1gg7rtL19qYTshiuiR0mLmH7YhEkajxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ibLl14nDq0sh9DYejhQl2Bbe4XsW6sO97FzXo1VLIn4=;
	b=D1qIRhVICBlM9xK1ZK39TUfZnwIjDRPMvbh1zMLlaKDJUAFQhzo9joXEfpDDu2Hjh7t6
	 wQfhoXgaaQPdsDYLP+oTJk7eVqdm1ctU3VSOXNFnw5CDoHLB70xc/IfOVeW8X7WRhlxjG
	 iLBCqV82kxojnGgy/Jubfzp4Al0nQApovNR7qjAqaoItKyWwXBJPZYD1Dd6SB/hqSpRdL
	 tOYZ4saKTlrbLGnzyGv4q6XUfgioMqYzNHB8zuKaRixszZq0sjjfMGCHVkLSpxh8WWd1i
	 lEM7iu3CSLA2dG5iF8JAe51m7O8cij39mEKxC8dWyel9aEgNQRWzPB8nNm1cPM1U5KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXOrbKmu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M3tEH3Gk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BAA606A332
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2BAA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXOrbKmu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M3tEH3Gk
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bw731860201
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:34:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ibLl14nDq0sh9DYejhQl2Bbe4XsW6sO97FzXo1VLIn4=; b=FXOrbKmuWK/pYFUm
	Pv+AdIhpEkLlDOlZFNetLT/3OEo6RQwTuI+yhC/tSQgoxNRSgEx/I7zSh+MSARnG
	/NgFAchdjcrNE1NTn3X4vGnKhvQd5DF9eOjTK2pz9RRNVLiV8fssH36/SabTBmpK
	+adUeiMvWcAAiGEr18osWSEZpWuJIfwbsokc8M20rlFYlSSr7AxMza2pUPd4Y9e2
	hIeKscrsR0V5eSscTidiHqr5eQkC9c42rclkma3RDUQSSACxheH+VBQGW8r3/hOi
	5m/JJt5/fnxlsoVqjvXxh1bcoVgoZ6d7+ZnuE0F1jDpI9+WX3XgvnXFQg19QUi7f
	cI3zzA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51chye2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:34:55 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56033a7dc23so874731cf.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500095; x=1798104895; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ibLl14nDq0sh9DYejhQl2Bbe4XsW6sO97FzXo1VLIn4=;
        b=M3tEH3Gk528Pjx4F3HrjlttYgqsEuNPgoR8dd3vg43MjBLt6yYpzQHg67J3WPeeUjH
         gWcprFgnM2Bnpy5aXEkRaSNrDNj3O9/uuiiILmR6S0Ru4TBLtMWWFUDel4RW+Gre6qYm
         YQoc7cF3Arj7YfoD0uA+MnhL12kOgylKvwM88Ag+FJNIhh6glj8Vf++b20lm5ntAEWP7
         VrhvFTh1uq33QPanFNrlUfKkuF7Bnnc8UpAxPZcBKB0FeMUBSWWn8+MW3Ha75aw9X8d2
         HDFtO/SBptRdIMkIR1YGm+Az7X5CZ5N/AsHvK3Z5Al/riy16kBnuBM6xJ9ui48UD+aHE
         3WlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500095; x=1798104895;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ibLl14nDq0sh9DYejhQl2Bbe4XsW6sO97FzXo1VLIn4=;
        b=QdQ2jy87Y9MchgnuTfWfotajWhJFQ5e+UmsSl1p2VqGsgwC0ODApPvHwTyY6Lht5k7
         gW+0i1GTnQLC4eNIBqp6/Kg1HmuuZaQZTgvtSrhnV3Xb7htLjAhsTRGWOzvL5Gl3QVR4
         dJGZ5xOruEdwyYWNxV/+6124rbnOf8LSvqfH8+COiR0BvZZyCMpLA5eskcSme9AiV6aI
         2KoSYtrmc7GZSI4KIyJf26DfoJjdOIRv7Ow3WPsEAgafGvJjvhTqdzDDXjvzDkBcvgq6
         3aGScnIx2y+68m/yBUGojJmRKGzK/Qu40/NKfbaAPo7MITU8udNBXA5hUCyuMiKmvkJG
         zO4Q==
X-Forwarded-Encrypted: i=1; AL+hErHNUx3Se/Mk2kW+iqtGYzYPj7lt0wU0AToKB0zMhqytSc08/VjcBYuSGIAhf1RPYRldlUvSEe3do5gz@vger.kernel.org
X-Gm-Message-State: AB4q+uFvJ8J+KLd9udqiV32q47Xbavie6iyeuVMoVW27mnf+Qy6Qj79N
	rpYGfg5GyCY0iw1pzAtHqSIrji/nMgCf/GT4PYHEBKGZB4z+MmCB7cP2XEPYCDcC2hdp3WtMd/6
	ZlUqurAEBiqAQevgkpRA4W7oN/bmNVH6TwuneFT82NCysDAdPHWXHnlw29AxZCUG1
X-Gm-Gg: AZFdTZeCv95bl6P53AmdOh1kFNWls6vMjRypsjPivE0BbN3bFttM8WMtEYftVf05koU
	/YvHFcrW30sfCuTZNrN8EVVXdSpoYSRn4BbsUPdpIAJDlswfWEV+HIjaYhufSPuEWEubiavdwVb
	bjKCDJf13YrqxcR3p9CU6xhtPglxglmWqiB+8ezd/M6SSLr4zxKn2n1YgvB40oKdpkA2gw5SMkg
	4C6XQjwEUfvORtOR+FVEpee9Dl/LeTDVdbOeesGgc548gRkde2x//GdCYAaAyucb26sSTORYUyU
	k30sQSqSeOwvjq/j/pHoWC1LJXd8JH5vRZK4IeXVJAwnPHhEMn6Sa65GZObfTJPmiQQ/L9XSaEc
	u4xS2iN8Q2TZ4OJdHj3O8hFUjlxirFxeCDythm10uE3F6y85k8grgWNoXEbxOoBzA5GZosFUyVt
	XpIk1uuA==
X-Received: by 2002:a05:622a:8595:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-56050a87729mr19587671cf.5.1797500094855;
        Thu, 17 Dec 2026 01:34:54 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-56050a87729mr19587431cf.5.1797500094396;
        Thu, 17 Dec 2026 01:34:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f17920sm154081966b.84.2026.12.17.01.34.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:34:53 -0800 (PST)
Message-ID: <93b2dded-7ca9-4b38-a242-97dbe1d26e8a@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:34:50 +0100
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
Subject: Re: [PATCH v5 0/3] media: iris: Add support for mahua platform
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX+EPycZlND48p
 EQlRA/SmMH2g0ivZX3Fo0pA/0POtU+jyQ8z8/9RS53fYwB6blOdipWzeRlrN2/mDYLahTewRthT
 k4HPVpm/kez9xJrwZ5mM4zJXef/B5FQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX8nWRvJJItcJA
 L9kr/gCsIIxwM2Q1LoNFqLnp75cUUFFXmnDAoUNjKSn7TUisjntJTIIj33kY9WIqJhgq0guY25H
 5wKlh6HaLcElAsA4R3bBJicur2rVqvgkHtD70gd+3T4Oc872SJIKV81XnDzYuPt48IpPdHa4sEr
 Fgeq3SoBiTiMkKfd16sC6b/S54HPv8Mi36LkIvfwiTU44BodT13muBYFYC9wVqj4BmVPnWeuzD8
 bpBIMQ/4lLiHk980NRYS2Wejny9hEwsweKJcYgDWA3nMtABNM1QBzQB82f9ELmDHk2sLPV55oVX
 mc0C6YMRFLx+4TcA+DfB9njMndX72mXng/qEc0hmihiPXr+tdVWN3sqrF78bGtaH//DEifdbPKE
 gOFSWwx9eDwOxjOb9DO2MAf7A9vYV8txO1oX4SZzW8y77mJomuHQL/TmoAcvCoKGsU1Ngs2aNqn
 dPUk1ZhpYdly4bEZsUQ==
X-Proofpoint-ORIG-GUID: BxRFWz9qrGS5ve9nls11Qhbtqh_rMqjT
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23acbf cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=zsi_aElMClTMOsyu0mcA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: BxRFWz9qrGS5ve9nls11Qhbtqh_rMqjT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170037

On 12/16/26 8:15 PM, Deepa Guthyappa Madivalara wrote:
> Mahua is a derivative of glymur video accelerator with single core.
> This series introduces qcom,mahua-iris video driver support.
> 
> This series depends on the Glymur Iris enablement series:
> https://lore.kernel.org/linux-media/20260917-glymur-v11-0-e0c8bc914742@oss.qualcomm.com/
> 
> In particular, the qcom,glymur-iris compatible and the corresponding
> Iris driver is introduced by the prerequisite Glymur series. Therefore,
> this Mahua series must be applied on top of the Glymur series.

As I told you the last time you sent this, we can't do anything
with this submission for the forseeable future.

Please resend once that is cleared.

Konrad
