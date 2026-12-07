Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647793;
	b=YpGeyPMfuM2iCiWCLP3OlhnW/i94HHFbQdvoee8FSS4G4LLeWWGBhBycUP6oCSOZm3+j
	 UrqbIR9vgIlPRQAXA/n+wv8uK0CXXmsfAhQgJ+OycsTQ8gid7Kj7XBJ8RpkQI2DDC3BWi
	 27qFAD7MELjKzdMCFhwfKFkyT5RWtvlJ1MQR8oJOpwfqwqTEhdNYBUPgFhPZfkuFsIpBP
	 y2tywQ7W5grHbbByI9tA1PzyPQyTZnG3d5iDPs4ZLHdHbVtrvVWnGz0Mnd3rwiaH6aStm
	 ZH0ILbdJb50PN/Gq8pvhtxL7+l3pi3EWd2jsb44DHfZa5JSUTTpisLPJ7IZBcgnfVvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=;
	b=3aMw+OUJkSomWxDBpBaPgawOn/c97Bp22fELuW3jXM7b366TvpWUqfD/M1wnQwZm8I/j
	 0h7bV6fVPGMLZthw9rBXfD+gawnKGTRlkzR+BEosi7qUwHuEjvSzyvB1f7o+76p1+upvH
	 5N3eAYLk/JVwDysUZ3vZDDygSXWgV0FS67SNyXr1jMHZHOe6v+e58IsNAIZjjxIZ/q2MV
	 2RV29nr8MoG4qACIrGrw4eZl/tmGBqcQirr0UTQYjfDAk5xlaG8aWCYhgw6tw5prVRiGw
	 7wQeBPIJUXj5OhWhnv5dqe17EPChAWLzz5x0zegmg1hhvRlKF0UyhQwS+PbbVMLwdkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RveZ5ujZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="i7U5qHE/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7AE8606A330
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7AE8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RveZ5ujZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7U5qHE/
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AjLCA3090456
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 12:49:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=; b=RveZ5ujZdczMfKuh
	+klrCi//2VljpjMWjIlWOQkynvUIoUFZuKIsMrAiDJ+/027YdUMVQzfneCJ4HgOx
	Bzi5DRZllvUNpC5yY6yo6KU33OFDM9CYk8obNviwHr9B7L0iD2DyvzyoF7m1Qmfu
	DMWjaVO4XicKF00x/0mPbaJBBZMaB/FKeCVNC6BQF1W+SCXgMXEz+q8aJoPjU703
	LN6iB/r+ynfsCNaE0ctK3KcG0Qw3PZuBauPbS7vFi5J7tlr/aH5TfhBN3s1Zci3V
	jOMXyayg0oGl6Pug71KqKye/IuLfwb39PWKmyC2qr/JQzl2WbwVq+v7Z4Zw7E4mw
	f35S9A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayggw9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:49:51 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2d54356fso7336071cf.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647791; x=1797252591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=;
        b=i7U5qHE/kAwJDZu/Vtt801yIibayGveVWcJG1Qb1cuuRch3mSNHbSYG/dUqUy9aT28
         HHtXW/L8a9Grj9FlwLsTnqZbYKfCMiAupMhGPVcA/PHtjMZ4vIO5JU2xgKfcc6NdjqO3
         DMF2oSCFIykNlZGrT1D6cWjOUbs/Hi/nIYFf2w8Lmqe+8Ye5s0vFA3zc9qg0TUKVApki
         CZYy93ijBJDx5er8Yt82ZQyzpsSCljq2BW6oI3clb6f8he1Gus1t1URCNQkm2Uza9ecm
         KZjcojV7u8Br8j3UkfeLMvM+QMLNJ2D6Skh8Fy9Mr+Krq7Ry6ba2Vn1mUYnqYgwMrJW+
         V/Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647791; x=1797252591;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=;
        b=GqL3/9etYVO/cyFHeoe1+R8/iCXw+zu/la8NM9632Ssin4I/BF8jCbnzd+vhvcmYtH
         UEvpDJukYZHcxkc5D8uFShEtNoxCTB0KjsuyrOOwY1gDBrPw0IAghGxMbRHPHnpeTtvb
         X8JB14w0FGPUFl9wv1Fi2dQZQtudh6sXqhzKGv4OykWSUxVrZsteln2UwxjL6zh+HMr8
         JjmnUZuhgSaF1Euwa2B7NZpk/zkRZFMzqirm9aDPcFFQbWpVzCUpw5qCGD7GsxskFHKX
         SpMC/pVuY16YDMmDFgsxOVu9nWJKepr8msXODXR2diE8T9bzWMigMfedW6yGA2mz9ULf
         SRBQ==
X-Forwarded-Encrypted: i=1; AL+hErGtpPXDMvMqnZe+o9yDMV1vsoRqUous501fJ6b32RLxtkwgQCjJFz36SCJr3gbeAjohqV/BJptG4nlu@vger.kernel.org
X-Gm-Message-State: APuU4Z8PEbrGqhdJ23Hv0+5YBU1XyNkmGT6dCrEukgpJLHVpvjY8/zSh
	eAezC/vPBjWq8AGp57tI5GVnCfF7Y4DF5YZDYhcBMvd4vv1VvB7RJiCqHYRTqJ/nWRiXMjoR2Hq
	2J+3yvOS+8E5cAAad44Sf20RP2SFdOlzfFStatXDdPKS06HwXUBN7In4fqIW2/rqz
X-Gm-Gg: AZFdTZd0ZiTYaWyFNTFAbgqNXoU9p8Jm9lrg/1zeN+36J3h4P6IWTXULdKQUGqnwl17
	oJJPFoVjNwoQyt1020BRG00zm3g5llu9rNVo36EgXwt+jjgTBbsSJfueawmoIchWVeRk+Qu2u3x
	lw/jjYs8Yvoo+Hq1zmjJikrN2aCW6cWMwz6gd5qj4QucWaY0hjRug0nNrFvPkphzQwWSdIgfG+X
	uZyeecDJ8rTD7ivvrN96hiTS3mLmwdzd/FmZy7RGxpiZ3UgkT3x5eKpvu+OOz8lifUsC4ZPWmjf
	DGhW6AugX/SnFGzo533PamIvXxH6/Vbh8yspInUv7drdvOaClkVDZBzRWzccd75Hgpk78He4j5f
	vimvoOOfmfsWUhBWh5Cjr7se5V2n9JR1ZlbUp5KL5fGlVC1CKzbAmcspl9WTGCivlNPdrVA==
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr123371761cf.0.1796647791065;
        Mon, 07 Dec 2026 04:49:51 -0800 (PST)
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr123371531cf.0.1796647790659;
        Mon, 07 Dec 2026 04:49:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380adasm421372466b.15.2026.12.07.04.49.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:49:49 -0800 (PST)
Message-ID: <41651753-9fbd-4559-ab1f-ef7bf130e2be@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:49:46 +0100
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
Subject: Re: [PATCH v28 10/10] arm64: dts: qcom: Add psci reboot-modes for
 talos boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Song Xue <quic_songxue@quicinc.com>
References: <20261127-arm-psci-system_reset2-vendor-reboots-v28-0-da05a33b08d8@oss.qualcomm.com>
 <20261127-arm-psci-system_reset2-vendor-reboots-v28-10-da05a33b08d8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-psci-system_reset2-vendor-reboots-v28-10-da05a33b08d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX6qjC9EAj4H25
 Fuigl/evFogwfUyiXxPcEV2k8tnPo8+YRDR0eNmKc9p3hkp9NYcbFPQO81z/ZON8uXIl0aay/x6
 zUpr4vtE5+aaJ7I/eL2d4MkXOScX1umqySr91p8UEJu1qFPUxmeKVVHNrVT3RfRqUMUlEadiJm2
 f6baeSa6IzdD6wcfAb7bCKqk5d+cXOS+IAR331jPdna6+vq749/6EJ1ZqCW+j04oi6MoeK20F0x
 /WNnIf7dKdwJ6Y3eHJDMvQKDLej2Uln7hYveNf0mvpqLrLnxWhIDNFjwBE8fYJlPVpR+fDI9fxW
 aAnlrt4BD6Mv+slhRkBZpvu2tjUNRBcNpy3YmfMSbj8orMqzXVc9rWgP9Ma8EIJbV7etS3bj08R
 WqanNET66m3kavP0ZltqJJd82+VqAWyOaIQv1atTnnZSRNZxmFu1WxSIpFYQgGGkV8NPF3kyj7c
 vpeu7MucOiPjSX2TQcA==
X-Proofpoint-GUID: zSW4W52yCXA7fdsce7CNJwWxL9N1RYSC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX/uyZZ0rr9KM+
 wYb+1M+X9eQeXWWLdZ1R0RSPD34VNqK/YcFcaOcOutmIdXZOE1IKGXvD5OHft9UAwCyAZUJTX3m
 OZ1e9KZUmI5SydJSsSlvHIYLzFWoYGc=
X-Proofpoint-ORIG-GUID: zSW4W52yCXA7fdsce7CNJwWxL9N1RYSC
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16ab6f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=gQIYao0s7bsbNDOa_IgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 3:27 PM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for qcs615-ride, for use by the
> psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via the
>   Firehose protocol.
> 
>   Support for these modes is firmware dependent.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Song Xue <quic_songxue@quicinc.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
