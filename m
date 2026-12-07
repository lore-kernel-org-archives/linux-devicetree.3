Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662450;
	b=zM3+wGeDXAwt6DWa9SSf6KuPp3xC6pDqGNONQxVDxcjLV1fAmz9lp2C5+p+q7PGcvGxh
	 GF5T25EzZcOCiiwz/P2hHYjTPxG+KZxlYdrHhHi3BODi/LwOweK9y4N7CL5Ea+cm8KGj7
	 XXyJ5FcbtaHaYk0QY/JyICVQELmv8fD22qU9FwvsvVE3eGl+hXLL6LKGuEgPToLOBFQHz
	 Yw5HR0AUt5xdKBjb3w8olOMPmKEvBrMHxXlCCWiVqvKmSTvhN7Ps8OjmHW3mpXNkgbCwe
	 DU7tPKQ+KYoYvgnAQ5YAlCDLGTH/S7UY+qtxzMe0wENVmLsM83FT35ZSlCFO10t+E3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=;
	b=f4deahOuXSgBYSSBNsQsThUlr6a3k+xP3P89dhY1CqV/76JpzRvCxCMkadLxQqswoyyf
	 Y6P5qQhS5NjXkTZ5Ys5wmrlraSaxftz8LdjooHMh6nEQvnLnMTsOu6DZxVd0M7u82eFvs
	 9bGXhXD5iAfsXLJIxo9fACiddESw4KkyBvFyX3JY6G4ltkgYT6NKlb/zpvx+3TkX3xcov
	 OBDRINDcRm8wRpBmq7l/oznVFqmAfw9QrpbrGh1LjgSi0o4VFAS3rIB15PsUglGR3p88W
	 YAgsVSDiahFwoT0w62z6/VLleWqSZRxgicv0Xam+ikf3sl4AMf6YiZeM4wQ46CLenwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATcxor9l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gAy6RAYr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6903606A32D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 16:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6903606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATcxor9l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gAy6RAYr
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVQOv3645062
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 16:54:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=; b=ATcxor9lwJGwZK9J
	2nxzcyv+dP7beJkZ4gF2Zz98Nu/g9vYL8Dh9AgkEW9yt7393XBGk/CrvZsbo4ZDZ
	UujqqL/AsF3Trr8w2x7qdNHVDHXrm8876Une3I5hZZoK+l7ezdp7c58kHTSVe7xk
	oRn/Wm59Rgz5uj1WrcmeYCyLo+GOWR6o4wTbIG0OMof8wt78DKswb4qFKQ2/4Lbn
	f34kD18nBzLRT7q5FNDyHyCtgRi1dAL7cY3R3RFtTzir6oYshDZq+MtSlitRjqS1
	S0IJSisY9/zSVumS4xnE/MNwS3CR5AXi8F+SDck6WS/K0BAPwcLjYKTJxdY1Bxl9
	YVipTw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf41d2t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 16:54:09 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2d54356fso8083741cf.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 08:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796662448; x=1797267248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=;
        b=gAy6RAYrSUyq1BPhCaqegSAgSttD8/KQlXUTzBcDnwS6wRww1jHpNOJBbt4zpwGvl6
         KIkHN30xPhUiQzXJtWRoIt4pbLaFwWIa+GjNyW+kdXpKwKspHyMWaj0Xwa3DXUcdjTqR
         IYOrHSwQuwF3bD8ZaZBfK9dMg9HvoB+ea5/SfnOX3GbD+RjyaYnMSTCP3Eu+q5/TIdQH
         c6P67VM7B6ny5aOGVSys3Bhqu6KZ74lmJNIEk07avE0gMQGasAk7JILc2jja4NYGadcP
         Qao5oubgLncTbDANnuWt88WkaTSAEsmqnK5SSsvWtpCVzuiUeAK0+tacboPXPBn/mpsy
         us6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662448; x=1797267248;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=;
        b=wEWD3EpUkFw96XCq5x+mGlD6eU7eGsHa/7Faj9BEqCijrySjay6cN4Vmfy72xWl955
         +a5sk1OnXW/CYuyOy05WyRoHmph/LSwqUPSnXxVvopOqi7vsYfBuHNzNDBP31cxQ6f2N
         AYdKtoPFDmebispV/qzmqo7XMFSXAgjLsRtw5nY8lPayRZPgQ/Y66CDpgOLnelMi9rLg
         JYO/fXHXHAcSRSFT8qxPYeblYNGQZTwfotMRyvYCdcIcOk4wpMgEQ35J+dBJeIi51kUM
         dizXrxxET4ZvWoj+IR9EytFWRosRKPCsSp0sRgbZbE90R2/exY/xaPfkOPeh0lt/ASuG
         IqfA==
X-Forwarded-Encrypted: i=1; AL+hErHJKFtWeaeQO1zZ44adlWr/XMig8P1M8qGQqYqt3XbSN/caMgS70yk76XvyCycWH9X3LIwqtTbYt5W4@vger.kernel.org
X-Gm-Message-State: APuU4Z8P2sbKCsxbMGZS2PidWDlsRWc1zFRu4SOyixqBFkS97fW3pc5f
	JnRENYOT/07BdG1s8k8AYw0MSOeIPj3jYLFUOMIKxODJZl0QlM2zuo1tytN6PBAciAUcjesIUVN
	F3SHKySv9j9UDXj12t+0kDiycSCKVofXi7EDmXDzfjywlPYV1D2JEpcCGdrN21T6I
X-Gm-Gg: AZFdTZcPLP9cQJY4/YSFnNAfxOHQGC18Fheuiua4An2LI8dILpiOT/i0vQkOIVQmXee
	u8U6ZCg27ghBItKsoGV+JNdur69f/5PV0LTfENL4WO3GIIl8gMhsV0XrOQBeyIRP6G8kgRpehrT
	91ZLD8U/amaD/BZXUc3N202+sx8Vxth7Uc5i1VHw6PiPpQhMi6d88nT27QQPfLOPA+W+Zdt0gqH
	iCSrDpLAMuk86qxEa0XCCu4vntxwpx1wtTfzYY7IJd6mSESu+PUTVFJmZTACiK+2e+qx8/PoGP1
	J/EU+1qQ7cycOip5QI1cAuT+ljXqv+0Q8ywFvnMBHvBi3nlXwqeb8Ah1w1cBCOnuGLm4hqC7IO2
	A7zxqaw8jSHneANrnOUqtDEsdFXM3ELrtbuhlDpGETKlk7V+Ih7Hu3oGBHXhSlEuF28fP+A==
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr96206151cf.3.1796662448161;
        Mon, 07 Dec 2026 08:54:08 -0800 (PST)
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr96205721cf.3.1796662447680;
        Mon, 07 Dec 2026 08:54:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c526c34fe9asm387456466b.57.2026.12.07.08.54.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 08:54:06 -0800 (PST)
Message-ID: <f2da193f-4dbc-4c22-964e-7855349537a3@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 17:54:03 +0100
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
Subject: Re: [PATCH RFC DNM 09/15] thunderbolt: nhi: Resume the domain if the
 NHI suspend op fails
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andreas Noever <andreas.noever@gmail.com>,
        Mika Westerberg <westeri@kernel.org>,
        Yehezkel Bernat
 <YehezkelShB@gmail.com>,
        Mario Limonciello <mario.limonciello@amd.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, usb4-upstream@oss.qualcomm.com
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261124-topic-next-20261116-fsm-mvp-v1-9-a9b45c69cd38@oss.qualcomm.com>
 <20261201074451.GT953667@black.igk.intel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201074451.GT953667@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: pGlmkXCXi6QyNUaYI0DK1HiN798ZAR40
X-Proofpoint-GUID: pGlmkXCXi6QyNUaYI0DK1HiN798ZAR40
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16e4b1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=zsFhGrHt0Tu_1ruGWhUA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX2pemUQ+AOL3M
 9w2dYsC4HhpV1eqw+e1UhngewFw/N1OZMlw4sa/8v0XJFgBAUu34kpmzOMu6Dw9ecbbfdZUr1Ti
 KKJUuWefUtbw/Ctq3s19Xi5FjtDkXZs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX5aQUnLsIoe3u
 CgFPBGmvzuAm+cZhxGB1lra9HP1bLYADUeDrAfDERoUEU8BG3ebEepZnfXozw/vLhhe8SJMcNBQ
 surajl52oxCuS1IyaQDETlqiTQAH8SuLkaMy0XCpqgOa97ogV+yIql1cH/n60wCN+i4j22L7zej
 JAb3aI5XVeDsXg3omzvGQdgU648V7V+rxQlCDuWK0+BwR+KLYUC/FELFo+cpk+UslOwxtpuwwhT
 mj+2RU39i1Zoxu1Pf7R+XHaGzGahXYjjQcXZx+W/7e7HtuSG8zRUU/QHr7CHTuCjBqWKgPjtKcR
 NUtvVTBMu1J9AhtEs/PhweEeNX8orWaSfbBNjXr1bZSSjaIlOLVr2Y+7wUF8JsciwIVNQJFftch
 mq2enW3IbNMUGPIzN4aGxYgEigAUSSUhpBHs2z0lj82bd6TmTfHLUqkDk31AvbvuXmJjJGF1YDj
 4y5WGKGmPMpdycPqd4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070057

On 12/1/26 8:44 AM, Mika Westerberg wrote:
> Hi,
> 
> On Tue, Nov 24, 2026 at 09:01:38PM +0100, Konrad Dybcio wrote:
>> nhi_suspend_noirq() and nhi_runtime_suspend() suspend the domain first
>> and then call the NHI specific suspend op. If that op fails, the error
>> is returned with the domain still suspended. The control channel is
>> stopped and the switches are marked as suspended, but the PM core
> 
> routers
> 
> Note once the domain sleep is started, there is no way going back until it
> enters sleep.
> 
>> treats the device as active: it does not call resume_noirq for a device
>> whose suspend_noirq failed, nor runtime_resume after a failed
>> runtime_suspend. Nothing ever resumes the domain. Hotplug and config
>> space accesses stop working, and the next runtime suspend attempt
>> suspends an already suspended domain.
>>
>> This happens on Qualcomm USB4 routers whenever the router firmware does
>> not acknowledge the sleep request in time. The op then returns -EBUSY
>> with the router still up.
> 
> Is there a reason why the firmware does not ack it in time?

Mostly PEBKAC. I think we can drop it.

Konrad
