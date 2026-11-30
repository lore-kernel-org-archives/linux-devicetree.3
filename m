Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033781;
	b=OqgS4Y1iVgbmdeYTWmI7Zp+4KJXh9JaCgCwHfghtGJ8h7OluCxHpnWTow7GO+gRO/0Vw
	 q0xyP5THXIF5RKMYtIivFbK8UEFHVYqVhq1Kl9d8gy/lUQPJQamTlYRga6QL7p6rW2HBJ
	 96wai1txXNnMM8YpvnM2FZWZlS6b3bD+YN69Co6CdmKc6TZMRW5asOXvjYgyzbw1lkn/S
	 Zqz5tf6gQkqxc3cofx+N4XeBSOCeDzKRvIC9rQ/RnXyvMAm0wlHvVFNb6gW7n996WkJWH
	 z+HOO4/QpzKC+B9P1/Ner3rfJQqr/GAVADPTYYpPWN/9i6lMX72J7Unrq5rynt/QgAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033781;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9W5ERQs/Yb3KgO/4PDhX/wMZVw2Q37eu67U9iMUNYzc=;
	b=QdM9J3TLBuOPx6PrdlhVWTP2DGpMRw4+4F0ApiVsh0g/xBj8JIBVsXplhcQBqx6VEhWV
	 64i0Q3mSdD9cTeuzIGe5m+FebZDxWIGdRItqPRWcZNXjU2a+T792ndG0MLl6v7Wk7+mp2
	 NIQs2b7R9qAOUOw2wdrpx1XN8+tpemnehCF6H+rZ2RM4jw9KUIG44aB8di3uaeTJr9w1z
	 cAD6amIRj/X3lEoqwOIAhO911LX4qHAw1k4+ZAGvphkfxd0+RSz3/8uYWLMfqZJu33dEN
	 Ffqe6b3Jp0wjENOzQvPeY2aonC2ew6mSyMP21NxPDanshm8wJhPd/pCxouC0ZepBNGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVnJ+ht6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a2+M1VTq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF803606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF803606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVnJ+ht6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a2+M1VTq
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VCcK3018291
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:16:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9W5ERQs/Yb3KgO/4PDhX/wMZVw2Q37eu67U9iMUNYzc=; b=NVnJ+ht64oxuWj8o
	kN4eLgW4VrYazfQu9/k1ow1rWswBXgd6ItVAPMWjeqjO7FcNgjEPPwbH//+gVMq6
	3kEjc2h4E7S0J4r07a3NCBN4V+HSfe3NkuxMGGm+jMNC6A1r4dIs1G5OQy9mfL9G
	0vTNXOg9QwxjTLWWAJfXaHcooH8u1lR+2SNzQ1TIsuwvPpORzCN/HCEsfABjopCp
	6T62Tsywh9Dx5yBniykR4GhoOP9jU5CUREC2RgQjZeC4DnZ4rzI9igVwW72AvYrP
	HJDC+C6EMpSrX55KMEaszdOQtl/5m6OgNhBAvok8+jFSL2ss++5O3ytZ84flEXx8
	k6VOvg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph579-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:16:19 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949dc497896so960462385a.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 02:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033779; x=1796638579; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9W5ERQs/Yb3KgO/4PDhX/wMZVw2Q37eu67U9iMUNYzc=;
        b=a2+M1VTq5npn90jO8+d6lmhLKIbEqoRzEjeeuU0ipLYJpqjwFUQxoXT+CWfkSwRm1L
         jk5kOUmAN/NF7nCw6MiSHZJTfTT1Jb2j+G9YZm9rJ35eb5KaGkOXrQa3DdA5UaGKpcpN
         fSqUSr7WeqfNJBocpB7hsdta6SplYnObF2IRcKvim7iIDR+xQ612dH02mZ3aoNLluFox
         hTABGd7do+oT8OMJTCfyXJdz/08gksUpp9AdIIGcZkke/Wl7C6KGg+6c2akxnsYk3ew2
         VcjsAIa0DznBjkG5p/OmhKAs4EG223G/VQcHGcl/CAnVotVuJgutOSLx0BJQLVPk/MTL
         Yecg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033779; x=1796638579;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9W5ERQs/Yb3KgO/4PDhX/wMZVw2Q37eu67U9iMUNYzc=;
        b=buPDdJs4pTXR2imtgr4Ts2WigmqToZTcwny3+XNMIDVvUE97+Pre/m+djpS9S5Jo1v
         XXgoH5uyjW5Jxc/Svb3DAmwSHONI1vJA6FDO7QFGP4/0/EonboDASp9EPWZI/ZOe9Otb
         EA9OX/JjW5fNA36YEKiw/WCZP374LABbQn2Q+ovzfoP73VCLZY2rQUYI+DrwzgKuom+W
         9phlVTI1XcNUureOgLQYJYgWp7g+OfYM6sUzcHaeYzwX+NTW+BEpWi39OW8jTw24Tn1o
         SGNzzxV6vbyqpL99Q5V3eZUU0+cnyv2is6rjVQvy7uyZysdPN4TKpI9qB3tuUDY5Cw1C
         SBkg==
X-Forwarded-Encrypted: i=1; AL+hErGb5QiDOw7AqN07Mh7qBQ6VWR9sKSJQm8QcaQNiXOualRFbtqniEW9J2XMA/S0o0u99rA604EHnNCyf@vger.kernel.org
X-Gm-Message-State: APuU4Z/ro2lqjDNsUEzZyt4b9Xkz2HyOZvVAEEgdyTMqqKjaQ1WPti6i
	0kg8qKd7/r7Xg2SW5nlmGpI4f/QxUPakuiDtjGTvxfU1sZz4lUY4nvBntfP3dGripWNOoTEJPK/
	de8QKuBEax/18HNDJdE/LKOc3UMNERrKxmlVhEugURkQ7A0X2To3+S3/lMxfkAJzH
X-Gm-Gg: AZFdTZcVJGuEh/KOI60UqK2i/RVNAush1F/3KzOmvh5pONjXINS7uoe/Uj9KaJ7ZkWT
	o29Lzdvkao5OMK80erKdYjtN6MnjR19NSPdknfGjUGmKJtWiqdoE4Y3/pHVQwejl36S9P2HzEqK
	PsNVLzA0/5A2imX4iPwWFquDepCb0YwpgW8g0FO/q2MsoQD6bXlXPZv/S2kjz3lXO94jNILEWod
	kmiZU2FKcQZpxomS8RPMTeR0JODc9iojxn9/JaYHibaeYetX/OkGt1Wnypf9arCeUuWeL1f2kMe
	8z1GDR4LOjgbQNWbD0RVWW2Y2qrWujdL3nUw/h7BLhgbuoUipzLWmofAgU89XKEk8LVoHgBw3QH
	MABkfcW/MN8ErlmH1Uq5X2QGhFT9PkbElqW9Zo3284G1Bfoxb3jPItJDPxZgOggUDzSaszHQ1AG
	rigImMe2YBEp9mdvEWkv3wI/gW6P8D5vPDC+lnmSF51/g6bbwjn2VCbCfAILWDkw==
X-Received: by 2002:a05:620a:6491:b0:93f:565f:e46 with SMTP id af79cd13be357-949bab32659mr4983338985a.52.1796033778904;
        Mon, 30 Nov 2026 02:16:18 -0800 (PST)
X-Received: by 2002:a05:620a:6491:b0:93f:565f:e46 with SMTP id af79cd13be357-949bab32659mr4983335785a.52.1796033778427;
        Mon, 30 Nov 2026 02:16:18 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fec7sm60976386f8f.26.2026.11.30.02.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:16:17 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] pinctrl: qcom: halliday: Add the gp_mn and gp_pdm functions
Date: Mon, 30 Nov 2026 11:16:15 +0100
Message-ID: <179603377333.18262.11337619133029970073.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-halliday-tlmm-gp-functions-v1-0-b8543d6a83eb@gmail.com>
References: <20261126-halliday-tlmm-gp-functions-v1-0-b8543d6a83eb@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: ltA0pXEiNeF6E-gtTSi3XBhkhXO_0cHM
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d4cf3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=XrskGSP87xW83rHnwWQA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX08fxCqKM80hg
 c8AHnYmIFluOBB1qvzuu/9TXg7HraX2Xeky6khilc9D82sPVTBNBvhNolg08WkibAw9KFEbp7RR
 XnZr4Cp0WgDBXdP7zd3mXHhX0dF23Ko=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX32gtOdZetsV2
 rpRt1I1YhyOVVlXXZKnLAiM/I8YWKhro6Rk/1ql1t8gwjewVIv8kRFvSxPlOrZwN/EKHNhEklGh
 DLEKUISirsivVO1ZaUp4ftd7kdefMxFSE2vG72+84oNhJer0d6HTSzG3GtgLxUo0dvp2NoCArgi
 CBwJaKr0VP+B+AA/g9t1vQAZTPK2vcUqUrLqJWKoxtai7NduPnQrAhXUmiEkwsNqj63cTk8FXAA
 vmaxMA3hO0IK1uR3U0qSCzH+qazteDgZjwncav1vfJWG6y4JieyvzvWxnfQ6EBLeNZcAQp+Ktx4
 vh3QQmm3eRLU4YaTEzl5qwHndTOAXZSbAOTxfaa3s05bp1gLe7GeZ3xqB2Afht0vIvl2LdW/8ki
 RbLUFfdzpuzY3AuwvNCpZ41aRgm3+iEQ2QspW5UsG5Nge9bukbk6BepwzehxbTzZLTFJaMbS7FM
 2Ama/xnbKnV7eLRCqHA==
X-Proofpoint-GUID: ltA0pXEiNeF6E-gtTSi3XBhkhXO_0cHM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300040


On Thu, 26 Nov 2026 15:22:31 +0000, Stanislav Aleksandrov wrote:
> Konrad Dybcio pointed out three pin functions that are missing in the
> Halliday TLMM driver [1]: gp_mn, gp_pdm_mira and gp_pdm_mirb. This
> follow-up to the applied series adds them to the binding and to the
> driver.
> 
> Qualcomm's downstream driver does not have these functions and the
> Galaxy XR does not use them, so they are only build-tested.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom: halliday: add gp_mn and gp_pdm functions
      https://git.kernel.org/brgl/c/54054c33e52ac186659fee0167e79010b2540aca
[2/2] pinctrl: qcom: halliday: Add gp_mn and gp_pdm mux functions
      https://git.kernel.org/brgl/c/8646b65fadc110a6b7ed7d07de5f2df76ffa2c2d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
