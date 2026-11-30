Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026841;
	b=GMWPr7Jhc5vnE2dwNoz+Sr96P2RpothzjdgMaunPkN6em76xI+nQoqhk/JqjpZuBXSNg
	 DSOs1hg+Jc8IEE1KPAWgNpSBjG+6Ac9wqiQnk31Syunt3vqLE4UsaFZJhlYA1O+/8tJl9
	 ZeJirVSVSZBaAMwtV2iILyh6ChjCSbA4OED6yhjYbp6uPM+hYd282+zo2z00b22vz4Ohg
	 03JtdicvSpY0WFGkrS4eh+ozCYLSjcaKN4oZCHPm8XhZBny0e+3zMDNFYZECxVwSKWIHc
	 88g+t1KW62CjtnMD8xlVJUNb1ksHM52R+UIXOIT/QRbjycJ27d1bfpcRZL4nl+yVGOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=baYymUqPLEJ1KpSJALPdlX6MD22FVysxZyzxOiRquc4=;
	b=i7Up8m2XuaZ7HzQSpSFtkc2g+IhSkVpVubVNbiT2y1cR1/bQP9xZi7EIFtzKAwzs/MMa
	 dsoimLRIEBef2zSNphwoKQ1wDcl5dfAD8gBjbotskKJTqicqy7479otJcS9PrEBGHikHa
	 TrFFCPu09Uao41PQBGY6Wvj/uYi8gcwBCv+wFZePuwtt88EmLN6H4NVVfFlkzNiTuaUnr
	 FvyuhNGc15ItTESSD1T9TeqCKGoMjSUA0AjlgyWZYXe5INAO1FG10m302ABgudA9oJ/V6
	 TDXDYxLOxOmWgWeq4IBVFBrVuWjhBi6XEnj4jgaQYHilgZktxxcHFoMmgwuSbbdkAIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IlHtOWQO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gJ6Zc9e5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5322606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5322606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IlHtOWQO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gJ6Zc9e5
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HJhk3367620
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:20:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	baYymUqPLEJ1KpSJALPdlX6MD22FVysxZyzxOiRquc4=; b=IlHtOWQOMxKnF2dS
	GMZSlxiY+VVyCmL09X36Fu9GZz+kNxymIGgb0ljz1rvATYxpeoJ9wBI0a4dKFtcn
	2kwkXVnGUT5sCPrPi/K9AweHXQl6GjoDOrXm2anNnHZJjDHYtdjI190Rw+pMEHx7
	WcyUIl5sdFI3PKX3aMI9pbP6f78/n0QRq+HeElxAyUsQrpJfHXhJCnpBJL9Q9blC
	2g5riQkRwVAa8RachExKZZMB3dtNQ46y38NW4YJJonhlk33um4pSyOG/eT/YPlxJ
	YCiLVjDseGLElrwsqPRu8q/D+sRTEK/X5aPJFFER6bSG4kpHC/FtZlFm2G1ZKdjP
	pnVQDQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyhsm0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:20:39 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92110774491so9877956d6.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 00:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026839; x=1796631639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=baYymUqPLEJ1KpSJALPdlX6MD22FVysxZyzxOiRquc4=;
        b=gJ6Zc9e58PCMy8Jpr8M1AZZrRWrj5xnLDDeZHoREH8m/oJIXwUh8GhMQvW3GvoBDAV
         UkHuQ1BQlbmJe9XF7p3VO72XERzBK5+Z5QYhp0FjMZp0gcy9DtzwG5A4xnN/aRJh0xcR
         ZpLwibdEMqwYkH9d4LlfO6SMSRSBKmT+jb9TedN/huk0HdPwcSwvWtZThmBjAVCsLScx
         0gt2s/OeAnATSzxxecCkTgdCpWTQtyhR8zLRH1TpDWrIk3DDmQPWTQdqzSiPetdeZrTc
         0HmVw7W0Z6pTOms+K57S97SA+eseG1JqosSie3OJuahj80Ee/7J7G2WiUPAOf8v63puy
         3plQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026839; x=1796631639;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=baYymUqPLEJ1KpSJALPdlX6MD22FVysxZyzxOiRquc4=;
        b=0jjUOsoSiamQdWY4i//5TStQTYg9kzhhE++ba8SD3s/p79NbDNQhVRHxrJDtuZHuCU
         xK0mrEEjSqc/eeC7p5zEzlVxUu6TuV2R99H5sk4yRH0FNoG5eVzy3dy5gty+5PE/BPz3
         la2N+zitJQLP2kUIsw+stQgXbnWarVwaw+Ck9zbODfWSQw8osk6ohcCVy7vn9U12BPeU
         uJk8L2K17BRcI44JyOEWmH/dzRZonA6KgyJP8OWQXJ+rmlvCy/d1Vkf1l2l/g2i1D+hp
         zlXzAhHH0Bb0l8B4/WJvvoCaNymQV/jrz5lr5K63dO9S1XCXmf8PJ1Q3db5/3kQBoy3X
         WP3A==
X-Forwarded-Encrypted: i=1; AL+hErGRKN9+A/NP21o1MhNJdRh8BirF5qK4iRPOl5s8L8yo0wePGjqIjhHsW2pL5e/O9Vb5HRmqoIiKiWG2@vger.kernel.org
X-Gm-Message-State: APuU4Z+dRfvlhhuqKvGDTdoUWjUemvRA0gvmMWKYuY+67w1Oas9gg/lQ
	OOeP5PKEahfvBBRY16cHGR7qp2llJnsca3PT0PmdaS8YGz6bNuyJ3R6ja5myoR5JVYYj+o6tX3D
	1bDpX4r8qZBXpVumcOiyYGRLt/7C+E8uiaWZ00hP7ipiT0Yc480rFUEyuh4NwMAvE
X-Gm-Gg: AZFdTZcJqcQ6fV0RxPElpDXkVaF1Wtm7iNWREH/9ugGULlpDEe7UZPoQDFg/whCGvOX
	Xc3Wd8qCAoWs+xf+0fw0jfNrZwYi1ZlLeXSxLULsPPGMaCx9NXjtyNpM7ojk+jfH/Q1yV0b3KnC
	cugZYble+GOVMrLhmDHmK2ZAw5R4PYC5Lz2pYKXo3NAQ3sGES58x9W67CBayPVbGxHeXyVAZJ+T
	OmTzdORnzTp4ya1arIGZGyPFVuzAUOPknR0QisKkam3NAVQhGkMDrtmxdLWGsX8sj63borE2xWu
	b7FHHACYzH/+0Ub0/lSBWoNXpnReIyCPkzpSQhCcFbeaLnw94XVerZK6yVrlMjRqFTuiYrtgkDi
	PcklE7H0g2h1lVVJhzs/saDSNVuIha6/3XwYgDNRhzQwRJj9t0Mm6tO7WFtZH7xBZMra1FGg=
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr410122716d6.1.1796026838963;
        Mon, 30 Nov 2026 00:20:38 -0800 (PST)
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr410122266d6.1.1796026838507;
        Mon, 30 Nov 2026 00:20:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm153870266b.26.2026.11.30.00.20.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:20:37 -0800 (PST)
Message-ID: <3d866e70-4ecd-4a7b-aec0-396a5b1010fc@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:20:35 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to
 mdss_mdp
To: Vladimir Bely <vlwwwwww@gmail.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261128235912.978710-1-vlwwwwww@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128235912.978710-1-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfXyj8pCkk2fSx7
 BnhhTfPRhpN+skrlTC6KtLXxQLi5q4XDeW0FbHjauo5vqXNbA7nZLV9YbWOuFW5dnpT/1CB7wmu
 PXAWC7rV7EBIXMhQybUxEeo3DCpkULq1BttrG8HgEzCe0vUZ+5NlJ2amNDxxsahuHnb5VLl7Yji
 DZUEw/e52zjJwx5d15gNdIF+UNvcabY/kWpF/wkkQn6HaX62Wt2LZj08I+0FtbxgAVBzY/rpve2
 aqKHxMKu5IH0klEKF5xjvCrFKk/VmCueODTsZDEXeENhyKCJarydvhQecJy2XmZLgn8aNv7yyur
 ZUjnR9SjCtgIznIh4bWvPN/zfZKt0Rx/pcXsl+0X7QThA6RT3824Ce03hPVQ/u99fJZGnxKA+Wh
 zAUE7GSGg3X3JWAvrCub8DtKYmVOqSUT7q0YUYhdChvXCLxtwUhlOqawVZF1BIBti1FB5T0i7v5
 fDFrQsTCryjDOcW5H0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX0/1LjWIGXWS7
 YFMATfdNUtAnGOyrqPQYiU5urhrZ7IyrWdrUgw/1mETCCW8XJirfBBBNMGO531JeTMeeVjxBCIH
 ed2jtclFT9KQQ8bxQIwQy1c+ew5qp6w=
X-Proofpoint-ORIG-GUID: rJiyfmwlyqLzB0JEVLlLa0RCvQ9rVkvd
X-Proofpoint-GUID: rJiyfmwlyqLzB0JEVLlLa0RCvQ9rVkvd
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d31d7 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=nPvSPaAHHFCVXu4F5jgA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300032

On 11/29/26 12:59 AM, Vladimir Bely wrote:
> MSM8916 already defines the bimc/snoc interconnect providers and the
> qnoc-msm8916 driver is enabled by default on arm64, but the mdss_mdp node
> is missing the mdp0-mem interconnect path.
> 
> Without it, mdp5 logs "No interconnect support may cause display
> underflows!" on boot and does not vote for memory bus bandwidth, leading
> to display interface underruns (MDP5_IRQ_INTF1_UNDER_RUN), vblank
> timeouts, and subsequent IOMMU context faults under memory/I/O load.
> 
> Wire up the mdp0-mem interconnect path from SNOC MASTER_MDP_PORT0 to BIMC
> SLAVE_EBI_CH0 as documented in the qcom,mdp5 binding. Tested on Samsung
> Galaxy A3 (SM-A300F).
> 
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
