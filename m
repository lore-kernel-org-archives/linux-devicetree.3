Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635317;
	b=Yu20iyBjfEEPJQpZd18sMg2yvdyfwwmU7jbOwwxMj/e/esB6FWSSCTBsnIsS4V2zYQP/
	 j5ZoB0jXp+97Z5Wg5UFkfGy2wgfZAj2X2pgzrbdRoZgUlwwDan7uj91/plKMxF9956O1l
	 qbwY6c9cn8vF+aiQARBiiPj4173fKa+ZtxH0nl1xIo6guI7iNnYKkw0lm56UHE9YHr2Or
	 qx/NK9459im68WiAusp9FWXvJrxHJ1chHtwpAjlhj6YJgx0IEmNTRMCCqtSkjR1OpYDuK
	 cGrgivDpX1lyStu+/N4pK2gl3EciRZ+5z/pFNyXhHjl9EpLDbQN9w0NfLswmmMLTzyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rCjpnHYvRZWCiDlWvx/YluEddaiv6jra27KNabJ8+m0=;
	b=4oPsPGaEuq15pLlFyc6zLt+VXuAR0rHkfdhXJYr0GoBLF436KKdXqFtV2Ay0jMCcoOrZ
	 dbbJ+XEhn+0szSOzI00fUs7hCgeYuR3Ap90TO/VKLUpAQ//XjIwMdDjdFSWYKPB3WmRZX
	 t5+MzPM3roC0pPSdllJyjQ2SWbqTdGCYMYdlXjU8hWXNS4M/+x/cZLTUmxkwq6xDQsMs4
	 0NbgEVXq0/nYr9EXjptXGcKprx7ukNjTOMpaKCBQO5VT0/pixho/O251H4+pcrlDA6lpW
	 8/WFfjw/OIPBSKdHJHDMjxn1sQJdDFLFcptnlduhaXuU5kY9aRaEC7Z/1Zum/P8Rt2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjrNvWED;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bxDjXplB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1387606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1387606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjrNvWED;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bxDjXplB
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kBcL1901030
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 09:21:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rCjpnHYvRZWCiDlWvx/YluEddaiv6jra27KNabJ8+m0=; b=jjrNvWEDPZBn+IOH
	GzRJ/6wag4lJvzCigAPLRp+kSR3euyMzFFcHhEiyFqfjhPtenHNgphIe+cth1Azd
	P9QlSx7wSRycZjv8N+YjuYB43rSBvHtYx8uVsK92V6JK9G8orYvB2Bt7YkgVcChS
	MlWurP45vA4SRUff0XlC87OY9ak+qGMr/O1Kj852NgpzCoA5fRhBWOdifv1/saZS
	Bufjin4w1JIjUk/cGJJdnBJBO5Dzl0aFuKIsaZFGSeoxGNSTNGgmqMlOAlsHbtMB
	DgJDJUwxgr2Adjj69se6+lGwtW+x9l2sxXEfNHCSwVVaC/sJGUPRP5E9RSfmOi03
	f1t/kw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0s0th-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 09:21:56 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db179783f3so607085137.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635315; x=1797240115; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rCjpnHYvRZWCiDlWvx/YluEddaiv6jra27KNabJ8+m0=;
        b=bxDjXplB7bdRz4iOMngiPy+j3Gcf0UGsuPJkvY0gAM+Fc115b5kp3gSqXzeqfPYw1H
         vuoQhumHomWaZFu1A0X8yHCy993GI8Zm6haWbcfl4kRzZ7SW2/VW/KOQ82O9hZIxSGEV
         jMoLZ9fHrC2Js5D39xY3Nhim1Eq1Yf+SDHvHAqNYaYXJFAbVv4G5779dTrBVI5NFXlyx
         OXS/4ZjT9yxZ0ic+NbvlVVxmTIfGwluZvJYqL92husuYaCsC0S8N1j2FjdMOR5SuxMLD
         lxmtx888lbDtB2yTYlf9r6pyofncdM8lLBr86BDu0+zKX8d9DV7d/Ol7zJL5HLpU5zH8
         Np0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635315; x=1797240115;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCjpnHYvRZWCiDlWvx/YluEddaiv6jra27KNabJ8+m0=;
        b=XL+jvqkBMGdXqR8pES5gN00zRQq71/Dba0edqRgkFoUfWYo3tjsRLvjIEq3OyBA/6G
         fHIXnsln7cMan1tK1uPWJJifksiHzPApvqBF2EMiaUjbhXHQPVjJAlxxOJGvb9KpvWNC
         2sRGmJhByTKM0hPRP2vl9LLP7kOW8xsb5xLO+LxGytyerN80ORm51en2AbtJHuVj27WY
         F0QXk6DLsUHqGDL2aumtd77+Sk5rUse5lkw1ddmBRF43t/MgPEGNlU/yv8eTSsrh5UMk
         H/wZxn9plVYZVmmJ0fjXf9rt3n9x5nfsI++qg8GbN6geQOOphNo5xgyAbcgAlBqbxlTI
         ca1w==
X-Forwarded-Encrypted: i=1; AL+hErE5HwxyVZ3QlOAF5K9RlpjwIDC/KDLxz/aTbwNO++zJJFC8OkeVuHAzCIn/F1n9gCAD6uHmr/d3Cdge@vger.kernel.org
X-Gm-Message-State: AB4q+uG5e+Azb/7tqH4zQGKJVsxKvEB3DZMGWnDyhQ/utW+IG79vaeW4
	C+IsJNbTddUJJwKhEKvW22ylzdKTi/Oledsvpwa3Tn8DmckLxuQwrtKhJ6RHI1qmSOxEuI4shmx
	JdcP84HIvBGuYB5w8znklD4z/7eleLpfxQv5UjJWtnVCaDgE+JlWHihwyDhtxcRho
X-Gm-Gg: AZFdTZe+q8aOODnq+hAne3XL8aSODncMPT7AO5j8vgdwLsx6GbkNTsi5GoBUlDpOh7J
	AL0ouFrCIBg+80jTVk63VWDZdytDLZPhskC5nRf1rbTIOzpIbmuxXtwEd+W+eZrkmDG8U4HWGjr
	fi20m1/HQSWRL9TGyB8I6D1idhiOYsBXYyK2azBjFCYanyCgm/RVL6LnPFac6SlERVgyNgl5E72
	NwCyfBLutbq80T+GrbXTJQ5YrFDG6i9/31sUNdqoU31mh2B+yqK1cd4M50zJN1H9bBOw+WnI1cH
	03AWbyfGse2NyO1JWP+jPTSx+UINzJWAJ5NEWv9/sfn84KBFdHePhH766gNBySP57C/01gj7nY9
	diSVBnZ69IwKMqhakg1zMOOYHbAKAa8D0eAI/T45UcoGxwO1ov9NnWzDK+NtLVaobi2dU1a0c2n
	Kp
X-Received: by 2002:a05:6102:2912:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db1ccc451amr2178785137.4.1796635315050;
        Mon, 07 Dec 2026 01:21:55 -0800 (PST)
X-Received: by 2002:a05:6102:2912:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db1ccc451amr2178770137.4.1796635314624;
        Mon, 07 Dec 2026 01:21:54 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm21749104f8f.28.2026.12.07.01.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:21:53 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/2] pinctrl: qcom: Add Seca TLMM support
Date: Mon,  7 Dec 2026 10:21:52 +0100
Message-ID: <179663531011.10593.13849719568034182388.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX0fNSFM7NUerz
 kx9rQqCM5cGAgUgHx88pYxPbTqUj/1f5G2bNGKcPDkFUwiraCXzZHaF4ntqAvcvC7NGh/pxLO0R
 C2XFkR+bIpmoLCxL92+gc8/59dqn9WhxcTBQWmYpw+23vHtqLz+Sn5EO0ga8QnBDKK8mf6vOgRC
 gevP94Tl6AkPuM22wSgk4hTKkIn/aTMKjm9HzEEEdf39BJL4v54KURjyYnN2ExV4haLxqwiY92C
 35xcqtj5O5XyhnoDjymzJIS+2+rZBQJTNvRdqEE2z9llaVvV8e90qtEXSOIPM3Jvq6ib6eba6KA
 gSbTXYYdcYL1pgjp2cDy2ZriuMyD2RQZsXyQeA7/OKNHiNWFJVI24QCClGdZpfqCE/lvM69quq5
 0Li9hA6Hkfc5Du2yqG8vSK1Ml36Z2gs9uxDDDw5ZB+VHzsbos7fkVSd4aAkOC5/mMv505DLbSd9
 zeB4vAgRTABGomXlelg==
X-Proofpoint-ORIG-GUID: JTIag9l1tdDYe6DIupnSiRxIHg1F4MCv
X-Proofpoint-GUID: JTIag9l1tdDYe6DIupnSiRxIHg1F4MCv
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b167ab4 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=BIhyI4_w3YRYnsbcZNMA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX3JHZHyCTcvqo
 1D76zGHxuveUj1ZohJW3H/LZoANTbdW5IH8tPJ3bYCV1lzMfWwYCZFSsscmMr9sukR+I8vrmY3i
 7xmsB2CGk241QwRheRd6a264QvbR0a0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070027


On Wed, 02 Dec 2026 19:46:41 +0530, Yadu M G wrote:
> Seca is a Qualcomm automotive SoC. On its SecaAU variant, resources of
> several peripherals (clocks, regulators, PHYs, resets) are managed by
> firmware and exposed to Linux over SCMI. Those firmware-managed
> controllers use qcom,secaau-* compatibles, while blocks managed by
> Linux use qcom,seca-*.
> 
> Add the TLMM pin controller binding and driver for Seca.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom: Add Seca TLMM
      https://git.kernel.org/brgl/c/9fbcd0737373a0b1d4700afec59df4cc2cced4fb
[2/2] pinctrl: qcom: Add Seca pinctrl driver
      https://git.kernel.org/brgl/c/95590e651be665339592e019114261b22650a904

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
