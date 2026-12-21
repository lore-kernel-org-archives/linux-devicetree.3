Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844925;
	b=FAwWvHES7K9telSeKVbWN/gJkYAyV4hTy4Mb80GAcoFNu6saiFWsxLQxbGsmikNN6BJt
	 K2LhYMAi9LdAq21YvGM1fRjjC5YI3l3WgZjnDBz2LpIsV9hXwRnjrsNr/I9hK8hK4Ml93
	 Yr0pryoQqqPLQkYwW467TYZXCqXkLIyOyZx4iFGaNlUNYMkSfpMP3+GA9n8aTwREhoOpi
	 njkkEPHWKWeGrgFphprzvrSe5XiAvLa8wa/2u/92bpHqBQbhwPaeFEnFzcE8p/Rfs4pUw
	 XypbUbIcC/23RnfA8jUxjHRXUSk/RIrjH+ugdIM0AlurZ37WdX0acuRPUlbH5S75nsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=;
	b=ztuXImHu4gfa385tXslSM3aWHPv4vAaOIXAUuFszYp3A6DyyawHenjXjDxdC+L+jyHNf
	 2Q5KO/8Ds6WMVzn8ol9zYHk8tVa/dGwthcjNkm60BonwMY0jPZRTklzyGASwOEoHSLRHE
	 UXKz9SN0x2DNvU4I1gk6PP6wh7jZo56Dm99Zooe4PmRsAO/puSzJ4D2xVSo54pF3has3j
	 B6nuKyLRGD0G5VmOSxnCGHRN2T7lJ6PQMazqtBZ/sVHU/sgzst02xAthVamo8YuaHZ4/C
	 /ROTOJ5UHX4ZKNJD7jCsikb3otAd39ObEmD7c6EpIgrokcJagqteuDSwFbvImr5hR8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=asDHlzJm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bApnp6cZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F25A606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F25A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=asDHlzJm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bApnp6cZ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pG3c3785008
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:22:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=; b=asDHlzJmjCJU7HCF
	SgQaJ49ulb0zeeWaRtu4I3SMtUoHNB3qarlquvvLFwXHUH7MpTsmbDIWMmjfOv++
	HJ6bWEkW8TuxKq25JCch4z1vlhxm8FK2ESmdsW/asP+D+NxiLNzeNSNWWjre72Af
	pbwyfQA3LeckfjHBpdrMpn2X8hG9UZWp4Cz81ptWV5DtzS1C2beYj71hFyNLfadb
	Rqqux6hsd6ysoRiu8meLi0EBN1EAUiYFSsvYLisK9Ot+16Q5fWO+ZlO0Apu2VXYK
	UPn1D0FZwgym1HRxdwdCVxRI19qeFfTVdBjxVMwIV78efsKsZiXtMJHxERSWXlj4
	yE7xdA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2agjv0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:22:03 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94fd8fa45aeso98377485a.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844923; x=1798449723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=;
        b=bApnp6cZpb2u32YjNw6irzNYiJkB8SB5I/27JXrYNqwQ2t1osP/EyGoQhVLeX8glBC
         W3E1DFxJeOCA0E3uqbXYB4Evs51pidtiLsNITD0UkMK8aufwDrRuVIsDBliaS86jiQpE
         h5JZkpXznT0ZmqMbslym6HX/Qw0LeN9GgGqxnDREsgTDrthnQmyQxffzHEKdHX76EisO
         A7I7xtSFRRFRoGApdHKJohiFzQYylg2/ZWGtel96fhKvqxVeC/U2aSeXkGYi7Q50arMK
         PiParnSZbBOGkC6cqgeViGhNfEz3KEblGUNG4IFu7lX6KsQHs/QS5b9kNQldE/ldZOKC
         ou2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844923; x=1798449723;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=;
        b=cUc8Ks5dLTKcNnm8UmLmcpWDv4XMRn7bM8LRjqd7SHJ20e3nhHlVCGQtpfOtLUeoXB
         XcN0KUh2e/mg7KFjLt6GHlpWFtuGlK527TPAYGdOqekwQDPL+j/0Fa5qY8Zw0kS0MIUL
         ImQaUn3PwMrtrvw4heiCwj9WMEOawNWZ1JDeBQRhWUNwaatsf+LUR7S6JejGTSAy8ByK
         uWnj/U+kwvdzZqWsDoySzg+Uc0UyBMywkZ0/s3/QiV4ehyO2WMTzY47koIHVDYl8diw+
         VHk7gfDtR91fibpFdzqIr1IDFNwfFu0MA80twuY+fw0LggHFsOMB+v5XKctCQxVptLfH
         /58w==
X-Forwarded-Encrypted: i=1; AL+hErEXI+ipFrS10hdDcdviJmg6ZzCy1cf/N/TIMWhKj03VLFpXBTM0BKKXsNmUyxouAFEg9GXFmKX0lOAD@vger.kernel.org
X-Gm-Message-State: AB4q+uGi7cL+EKsG03iJuzWNk2oT/gldSHd1QiFmJwJL8/P3HKvqjFa5
	D2LFGVfyXqTwifAlatCV42vDvWJtn3pzkMg0gzIPdaefcibhsn7DN5ZNP4RqydCK+k81viUlcSF
	JDSVEKDBU/lR7D4gRYL5raQrt6FAQnj8bMUWfpD+Z1NYYuX2juLVoo1Ag1SzdzRuM
X-Gm-Gg: AZFdTZfpPlpk1zSDOV3wanSxUE/mA++4sSYZDuXbj+J7+qX3eT9AG1R9YroBDsU1tE5
	OxF0adO2zsG91MRuf3SLK+tOx7fp+wmRbb0m+tnwAS1kZpg+KPxJ5qyiIs6ayTtmlN7WAnsDAid
	mI8SgBl3K3sAI7gThUZ/IJp/X872zUN1Bk7r2vNSUBBL9mDNqE37Zv2ZD5W7GZYmSqZW+MUmbth
	Pt8HwACQSsKhpug5cQVrZektEm2lk+EKjy1WaW1x7F5iwfMO2fEx+tSm6dnVCLTW5hRiIRx8fV+
	BaQpSrOOZf7Sk9wglebhdGGfFPKXu/DWgm1ZVhv67msNLtg4vAEOR/I/btlZqc435PLLscNvTq6
	WseEB5aKTVyHJEjZ+EFsxe1I9PM5DT+GslB+prImGjMQTuwWu4Eiav4x5PnyYjOup9dOXZZOeJ2
	DLCGsq7A==
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr4347641cf.5.1797844922837;
        Mon, 21 Dec 2026 01:22:02 -0800 (PST)
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr4347111cf.5.1797844922312;
        Mon, 21 Dec 2026 01:22:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637574sm152049366b.60.2026.12.21.01.21.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:22:01 -0800 (PST)
Message-ID: <09265fe8-21ff-42b5-94c6-bf0e001d1a5a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:21:54 +0100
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
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXw3VHxq3kS8wE
 8k+l54vv+2Gokdno34RftCFDSI3B4K1Kr/XTWvKA3dOwoNmN0kONWv/LtVPwDvC+HKxs9pTSwXC
 IaQqo5iquxhAzDo2wR4gz7vfs6HC+n8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX1d5tUoEM2X2h
 /ou8zAngQCZCh/y61lE8p4Y4Eton+6PEdORii4+BytEfsb688b37D3ckFPTj8+CL4Y4icc1iexC
 baIDKseVtQzo4SPULqwB1MUiy/UIpLzHzLLkgTLxqYInyAw/Uiv/6lD5YtCY69jfOX9R4GyP8pM
 ix/WP/8PeHFzCEzw7mo9C0Wh+2E7sGOAHrchHltvjI+/mFLTEwTZHZlMhzSw4e7oQmHLMFGzniK
 R5cCETahDp7T+nmwlfzpuJj4I/eCpjRZcOgFbgKdRfgBy499JKi8WTzmmyb8xaag5Lft31Zkctn
 2JS+Vvhg5PahXC9gGE49MdDY4a0zNHSyygcEjvk3aRuOTdPELeMBL2BV8bfYA95GTLF+RtGXMzF
 T7RBlA9V66jED8tlCM1Wcdvu1TTqit7rww1GDUtQh7vKmP47S643/iBAJvB9zi0S6K2+SYFUXdo
 mBLTZ0FPUJeuVqauLyw==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b28efbb cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=fZODfC4NkjE_dla0KLIA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: 5DqR9VfU3r3lpUn9rrgND38S1C2gnMH6
X-Proofpoint-ORIG-GUID: 5DqR9VfU3r3lpUn9rrgND38S1C2gnMH6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/21/26 10:21 AM, Konrad Dybcio wrote:
> On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
>> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>
>> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
>> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
>> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
>> scales the rail, the top corner can ask for more than the regulator
>> allows.
>>
>> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
>>
>> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>> ---
> 
> This belongs in pro.dtsi instead

Oh hmm this is a spmi regulator.. perhaps we should just create
msm8996-pm8996.dtsi like with glymur..

Konrad
