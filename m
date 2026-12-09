Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815189;
	b=QrxX1GigAfaTiQHz5kRVaI12JzUQypnZURjWUIMbRTY+Y1X4pic5MiTrzGij4KKqYopX
	 PwNYY0v+PWQ8be8mxqbBBG2YdOttMo2NKTG+/9QjTylw/yEeILlWAiJTN4KE9H7fyuyGM
	 qf+lL1yO9nw22bu/gq3YFXIpj2rgpc3kZUFYc6mzQDrTHVrOJlFIchBpZ22e60awKcGRU
	 Zbc3qD/EklWb991viv/WvNsRjS027h7vVzT2GeqrKXc8QrNsbJzmX5RMfLHWP19sI3Typ
	 zM+93YelsPicbZLNZj1ysMA3ty6tzvOP8I7+6i4mDkFF8rHv38+e3od03KMlcOBPFKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
	b=UUSp9rTsMUpgVVoynCfIE3gc77UzvtLinKcuZgmLhT3g9FEVlyZqfEisOQJwVxzcrGqW
	 x9a/qmFVaJyDFmXI5m7qoNJYepnpMxsGZgcvObFzWLKKzlGL9rlxCMB0fwB+wRAnaSLAV
	 +7LKsrPtpZkp/yqCPIJ+boTHbJbpMusYAwvuEzoCM4L+TpdAcSjZ9vALwVhDNBfLnDDfa
	 SjHx3n5Zi4NuUahSVen9MvhwuFw1yRWmLhDzK7zpOOQKOqbhdrsPU6CPkhoSkihvVlLJp
	 naanOneXzudCT12zGNzS41Beh/rgd88h498ba8IAKM4d6YVRtK5WwkFvr9aHy50MgQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IBCFWS97;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R+im3OtN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925B2606A335
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 11:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 925B2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IBCFWS97;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R+im3OtN
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkCp3088312
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 11:19:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=; b=IBCFWS97+Dqa6A57
	kWcW8CSAfLelj9G2kk2ypT79GTvqeCoigzEFw7PW+Zxb+yM47iMO6r4kHJlNgUNy
	Ff659VFKfeNsjd8kWUMT9qQViuPY0gsdlZNMj1nzQ+3mAmDaZadAOmWMu5Rehc3K
	e6YSk43ozmhStlASrsYNdfw0cYxvBM5YoRkSygO0lYoRWLW2RGG61EptDIqZc+y7
	aTThynbVmoOs4uPGj2+24s4js544l1Ob4wyHg9paapAu+Es1u9XLxyOqJ9QFvl1A
	zz5NEnm5WFLXPf9RTk075hsfNUXTF6Bk8w9Y02b0S7sbwdin0oDFuRKWKmH+XpLi
	35q0+A==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173s6u7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:19:47 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99064f8c7efso403860241.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 03:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815187; x=1797419987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
        b=R+im3OtNfm3f+YvpKtYx2NerpAaBXodd/6EwOlDfOXbVjaOyIQgsyGRFFWgYL78RIz
         3d3HSDy0qz6rMhFpzhM2mH6+TT0KbXQnCbNYZNA1+vsby5VZo5JMIjCPeYh//PIhfDJV
         5rlPGiHrpSalJvXHzRpYj8jCy9xfSR1zyCndabpNa+UktZ0uFNrvG/Q18sPsHklqxYU2
         +0zc925zrgMA+j7ufi+IDSR1uwCEaH+y2eSWwxa1R5JANn6ddFtk0xkY4VMgMLQMcFL1
         VERVRFN2601UhjZOr1nzLYZC95IPFvKOwNkp61Bae6zPjpSrTH/UQO5JW3uTsJWzvrGZ
         qaxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815187; x=1797419987;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
        b=tsJH2iu45BIKn1mXPZXCjqvxEYX+pjfHWSTj6XidVMeWoyHHPtwqjohEQuj89I4ADL
         HkT8obezFw2htu/2MJ7UkEHrm9yIoEogFW/Bfcov8ONiSRgsG+kMlM+i/o3YsNSeEn9g
         nWEJNKsn+gXCpgZjjMC+xdrZBpeCYKJpRcKUvMBFr11s3mIgxxGpg/5YhAaZs7vQlPsZ
         dpEUWsmedjxPE5J5kXFGO7ySw9SpLrXriTKiG07EWTWusMnjTspM+Czthsfl3aDi7e4T
         EggibWkvPJdz5IbayHXHAp30tzjA5YjjOjqArn7MNwgmoSHo9MoQubFjtogQjCSoP9LO
         wTRg==
X-Forwarded-Encrypted: i=1; AL+hErEWlLG4GSt+2tUIVtzCqAF0wYgDmJI9Di4Za8o27nD19FP49bPzcZu+kw41BIvQX5TKVgGLQqjCF4Os@vger.kernel.org
X-Gm-Message-State: AB4q+uFjHW9qX6Z4A2QsyUOrftkkscaiDSyHmVh/nfTrj2dNnRjVlWUk
	+KTDn/PmNz1rSg+3c/L/69dbluJ5ju0iJdgYuru11Lw+EzZRp+fehNoleyrN8T66wRVOmQcOCLk
	eY3a9HlixvKsGk4Smu5b3d8cf7X63mZdMjVakujKhDR98UPQy54O5YT6ysFs5ZP1D
X-Gm-Gg: AZFdTZf/QVywV4WB/kVynbTgnOssmyuPAYCAAqkM1BVXuURH7kPTy/6i3gLTF8ALEvA
	hFZ6wlx+4Ncp5Om+BPL74Y3r8niJ6hbZkYWU3dhkoO5wBUatkbGokrBdQq8XZRNWRmZ8o0O0Wv9
	kTS5irAn/2bMZIoJBK5xAdit3K514mE2KcB/03g44d9GExb2ZIp3v3S8G6DKc6031insr+0tkpC
	GdDeLjU5UXL2gy7U3Moq1UGdSa88zEws25536CWnZSiJpG1BtsavK99lsO0gsHCY9+J+spjcloJ
	s9QncIm4sR3XvddbKIpuJTskXutwemajfFUEvMk22yEMXBR3Rj5UXLDS1lmLm6iKwluZcMcqOlU
	fvl6e31bLhV+Zrg+KZZ0z5m8tn7HEXNS0K0K9OOj5eJ6tJ0Mpo9eLFao6YqW3vEhNO5aVs+84aP
	/t17uxNxzjtmDiX/Ok68DihOfJXFWDY1cCYPkJtAsBIetU6bii6oBOHMmnfsLNcw==
X-Received: by 2002:a05:6102:26d2:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7db4887a12bmr1003184137.0.1796815186708;
        Wed, 09 Dec 2026 03:19:46 -0800 (PST)
X-Received: by 2002:a05:6102:26d2:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7db4887a12bmr1003157137.0.1796815186221;
        Wed, 09 Dec 2026 03:19:46 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm5733105f8f.44.2026.12.09.03.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:19:45 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Daniel Scally <djrscally@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>,
        Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v5 09/10] gpio: shared: remove unused field from struct gpio_shared_entry
Date: Wed,  9 Dec 2026 12:19:42 +0100
Message-ID: <179681514904.54133.11469910087885381930.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com> <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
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
X-Proofpoint-GUID: goqD5N32AXItHRwEDK029bTcUZ6G_P5L
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b193953 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RlthYGfdBLm5Zfim5RgA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX73dWZdkAR826
 a6StUmR2aIo3xbpjamgO6duPlwlDrXY4Bh06eD+CO2MHEb9MeOBWaqx8jU4E5MGROEugiOlPEJ8
 bH/Ll8H46ly/MLnXN4Ohc9RNXjlXDkg=
X-Proofpoint-ORIG-GUID: goqD5N32AXItHRwEDK029bTcUZ6G_P5L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX/CzSBKKuHToE
 p22r0WTMYwaGRq8GR0vUEaCxucd7MNBNZRRBAehfKD7sD/HlP38h71V/lIkmQ55K/RIU7pFxDeZ
 B1tdqYmQ+2FmCJhEekMD5f7UYDjlFjqw9X0ts9356ZOZr4TK2YOkFXITiRhH6i7H28X24c3tBeU
 YV0bKWQBJvuf/tvV0kCZwZPylRWOsT+FPa8S9DQBp1uvRSO1+PstKBeacffAnVSTpPdXQytn3qz
 VwVQz11znePvT5vu34XuoUss0ci4aAS0TjdaYYu+O+hnH8fltgf2JIS4Y6L3cY9UqVncuQEBRk+
 nz/SuReWWzQw/FK1WfzgH9VIocJbM9zkISP/8Y92LnKeGsdSPf/4j1gQVrmA3M3jESUYTPkbowV
 dvTt0lbw3GmYie4E5Rn/Wp2nK0Qxu3s2gAnJ33Atyg9mRC2y/6gXgHJMBudkJTSaO/BSVAStdPt
 Z2zgfYmz3LJp+d7A9aQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090041


On Mon, 30 Nov 2026 15:47:58 +0100, Bartosz Golaszewski wrote:
> The index field in struct gpio_shared_entry is an unused leftover.
> Remove it.
> 
> 

I'm queuing this stand-alone patch as the rest of the series likely won't
make v7.5 anyway.

[09/10] gpio: shared: remove unused field from struct gpio_shared_entry
        https://git.kernel.org/brgl/c/4e35a458f32e59e22c5a0b3e13f418e3e5122852

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
