Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241839;
	b=fSC8n+GwVgtJX//Go3D8ecmhxxP3xorSZFI2+CDtmwGuXiKWMkbSx0s+z8eM6gCkz7Ta
	 0hci2aEmsbkP3stKaUdTnJT6hGk7V8I0IDrCukpF8tvsD80hzNHwQ+F1lzO45W5FjvMM8
	 OAa2YcPV0CjG5BFWtxQHG/ffn4lbKyoE0WCufSTUcAKsqXX0hxu2NDvIKimXMWZz/2/eM
	 q9Ed/cjLnks1PJBWnAPdiQmRWfZRjZaHJaWTrArX73lJX/mlt+MU7Tiw96DFLr80s+E/S
	 OwnAGpV86M6oMpzNTx9pZk7HK5stHycDfiN2NpYDQzuC3wy2yl+F9WUrhpDfZWc5mVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9nynzq+GS1TLZNVnCkBTPiD1U7Zp895pJItZLJK+ZJo=;
	b=Ohpx0c9bXlFr1ta8tXqhOP4d2nSy0d+ZgPITsTuKbtOeAXlf/zzgvG0Ifd7f0F1jSIhF
	 7rl1Oxja/SlFGmnUUHt2PEkZbEc4eWYmAg2w6Ke6/HWha2XAsAo4ENZVczh6EjYUED8/3
	 I7mGwwseMy2CNNW1xZSQhPsMKEDDbI2dboHChq1ayodEMy4HBU1ntKa0H9xHX45LR+GLO
	 pPsfK2h2Mja6DYfZZ4A9DBxZKhQq/hvaXTANWoBDulOWviR/A5/2c9iw/wisN8kcSw+bf
	 iJ5ahBI8ZdwpxaU44IDF50SmugJ8bgD71SyM2aaB/rKVQzHh1kYwfO1sGmm9h3z2yPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="O/bbhA+y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aiCAfpgL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8136606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8136606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O/bbhA+y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aiCAfpgL
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8vgQb2988415
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:50:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9nynzq+GS1TLZNVnCkBTPiD1U7Zp895pJItZLJK+ZJo=; b=O/bbhA+yB2pQvcg5
	BQtJ9my5lpKZ/j2RfOZTvGlW6S2UGG7+dgWvbtFixsQHiMYIelnR363zFXIs4b5p
	SndqPcCNKBTPVeduiLdpXMhm/PhTetAIxjlZYPzFZV+FEAVFF3gbD520SKFqrNHv
	zUPw2KbytGskRzvNQDi4cMOguBtEFuWis0wUl19pd3agvOyw3nYGvx76GqIc8UkK
	CK5yZCooqYqyxAgsliXWjDzbrS68YgNpBl4JzvDWMK6GqwT4aWGdZ4cVcIGHlm0v
	CQI/jjvanKlQvUA3geu5RoyWOn6A7cCleJCtzP/sZQn0OXXbrS8z5w63hUM6OqTW
	4vv1XQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd9871m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:50:38 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so3998013b3a.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 01:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241837; x=1797846637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9nynzq+GS1TLZNVnCkBTPiD1U7Zp895pJItZLJK+ZJo=;
        b=aiCAfpgLJ8M5lSCDa+XCy4Kylg24Bj8+eMu22lovtoz3KioX0AmZgeGt53C3cgbcqv
         IkD9Nj9FiEWcGTiaSoQRmxwfvNSL3skgDrzPZfGiisNhXCpPAmb6KdyB3Pn63cIDFvzX
         vzoEcZrcS0fEZjG39+qO+WF5rUW4jUk2dWufN3OAXdSO4NNl15iPA7fe9RMzMmCru9Z3
         Ng6ly5gm5Sr4KuLusjkNWY3zkgW+UEI7PYvI5I5W5/02u6iTwEXH8HBmrCyac5lPAaUU
         aORfz1NV+uDn09OOA5oqiKMX7p3iEmm+EE7LvhLQIFbOIU/Ydzvz66sj+se74GKo2x6N
         vffw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241837; x=1797846637;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9nynzq+GS1TLZNVnCkBTPiD1U7Zp895pJItZLJK+ZJo=;
        b=VcY0Iq/9MtC6dc6oN0dahk0qZrGj8uw2qG7dJPsPH3RM6brX2o6y7mnKQIMN3/yfFs
         X2bUDDoMeUPVvUriMr9QmYODjVt8rwbbl0e8Aw5DHK29nH5Ru6MqX9qeucdFzaF4eLdC
         ciizy2a4B6sJbC99PyaKEz7K33LsG3+Yv56z1S9+LP8ylEL/YHyoUOySby9pYyB6Yija
         QGD/q2LBAQTYhH5402WK17LmS7T+r/Z3VvjsCem1k+U0qR5AuVLnVUj4vu0GGqZLpfMZ
         kSNa666XvFiKOLONO1gl8hsA0EC/aChlBBqgDgVZtgcdOrNvBt7h0a7mHZdQOCxZirYW
         Pr5A==
X-Forwarded-Encrypted: i=1; AL+hErFR/YOG77cb38Z/SRE2vrWyhA3DZBHoW7iaQhPLNaTHNzwfKwNTM4Wk4xiTaRN7KFiWq79fFp3ceiNb@vger.kernel.org
X-Gm-Message-State: AB4q+uFy9STH9iNB41UXJrJjzwwD8pNoyd52kgFq9f3YTocUwCwyfXko
	5+LnY/sMngY099fk7dEgsCJgXM3sTWy981fma0hq1D+w/VsMeIOa/wl+mqbtkyGoi7UonQmDHlL
	5N8pkaYN0yJQt3r5j3VBOXAN2X54VQFtNBtrlD2H1k6ihOK48M1eU4yamvTYDtwTB
X-Gm-Gg: AZFdTZdFZMaiz4NYga3ndD+c+t9nKUeZU6vTmoq0VeL39thI+qRTgUdhBVbTfV0jaLa
	65ZtnYly4UhKIpAcCsHCFQLuxTRPk3ChnvRqrlJgEAzcQjmrneediQ0Tuhg1Z2KzJs3r5UAJoUI
	QAHTCZVBcbRLkccg0pmhz67ZoWBQ8ZIu/9pTrRxE+gaMnP1fyJW++WTi63bXhbahOOOnqUjqA+j
	YCjk6BYqf+0wZOSiD/cG/+2MSav9ZPghoaWQSRScYywRsZPmEWadYDQX8wtd+2WVG8Hy99waU6K
	I6dYcm9QcC7N6x+eUJniEDD//lZCzNoAVWA1FE/w0zTifz4g+G1PG8yEmRxZlF4SdmUY86szIRq
	81TmbiPUXI1OK2V/RREdqMuq5i+ej3ArJwYTmoudrzEC65B4Of+58FIK4nPvaTFsHhR4VPIx/B+
	vvsGRi
X-Received: by 2002:a05:6a00:2e02:b0:89e:b291:89c1 with SMTP id d2e1a72fcca58-8e984cd40b6mr5537425b3a.53.1797241837440;
        Mon, 14 Dec 2026 01:50:37 -0800 (PST)
X-Received: by 2002:a05:6a00:2e02:b0:89e:b291:89c1 with SMTP id d2e1a72fcca58-8e984cd40b6mr5537405b3a.53.1797241836997;
        Mon, 14 Dec 2026 01:50:36 -0800 (PST)
Received: from [10.218.25.112] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4564a883sm3103200b3a.47.2026.12.14.01.50.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:50:36 -0800 (PST)
Message-ID: <7053f7de-291b-4bc3-addc-3cf61a4883bb@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:20:31 +0530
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
Subject: Re: [PATCH V6 2/3] arm64: dts: qcom: monaco-evk: Enable SDHCI for SD
 Card via overlay
To: Bjorn Andersson <andersson@kernel.org>
Cc: dmitry.baryshkov@oss.qualcomm.com, konradybcio@kernel.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, mani@kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com
References: <20261105101955.3732723-1-monish.chunara@oss.qualcomm.com>
 <20261105101955.3732723-3-monish.chunara@oss.qualcomm.com>
 <axMafWsx1yK6Wfc1@zenbook>
Content-Language: en-US
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
In-Reply-To: <axMafWsx1yK6Wfc1@zenbook>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fbbee cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=ISnrlQgaCVGRGYcWUn8A:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: yRiqw-7ku7YJGRQNkEaDUqHhLT5W_b24
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX27voVEzA8cfA
 BmjgV6QHtZoQcQEN3cdaS9AvLQrzocdnKmaFh1s0MjKz7cv0FYqBbwxDGs7LrVEUUGNKcUFUu51
 hxzYA+V6PudCWRbFqWWbG2HWHQinGwXzp4LPM1yHlGgpQ6nGtMESqz8s80I08XPfDgbmx/8cMSk
 JJ596PkRaPxjg2jZojm63Lwblf6wnwWTvnyxyRq9voH8ObNacXs7seWlEJyT71SE9JdXYm6AyNi
 pAngHh2xfymvO5v1Rc80pL+r+EZh+ESdE2lgg/77I1XxT5yDQcbwIvDoMzzT39+Gy0DBtJaMcgu
 Cq1ErGZFOR1WwboRmhT8LdwtlxRy9sMK088YOsnNSWFiZ6QDuOwo+5y+HrNUzozl9E4kpf4gNlC
 mJIxPvnlU7WZhSw2QTN398Qk992g3CSao3Y4a+b18hKBeMf4OGXGK2wUVun6dRi7CrIfVSyfrfV
 5Bd+/ePojueq8idSxxQ==
X-Proofpoint-ORIG-GUID: yRiqw-7ku7YJGRQNkEaDUqHhLT5W_b24
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfXznXbg30jksO9
 mi2aX1adFMstBqpTWk7+CbQTKl/s19knrFRF9xCXqzky5Zz7w4aI1W7mQDnpP7N+geQr/cw1Cfo
 xiQH4TJD3LVbN1YrUWqOGJn2GSp80wA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140039



On 05-12-2026 01:25, Bjorn Andersson wrote:
> On Thu, Nov 05, 2026 at 03:49:54PM +0530, Monish Chunara wrote:
>> The monaco EVK board supports either eMMC or SD-card, but only one can
>> be active at a time.
>>
> 
> What does that mean?
The EVK board has a DIP switch that routes the sdio lines to either of eMMC /
SD card. The host-controller to both of these is common, and based on the 
position of the DIP switch, it behaves as per one of them at a time.

> 
>> Make the base monaco-evk.dtsi storage-agnostic by removing eMMC-specific
>> configuration from it. This allows storage media selection to be handled
>> through device tree overlays.
>>
> 
> Doesn't that imply that eMMC support is now gone?
> eMMC specific properties are added separately via overlay, the support for
which is added through patch [3/3] of this series. The host controller properties
which are common for both storage media, is retained in the dtsi file.

Thanks and regards,
Monish
