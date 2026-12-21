Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836903;
	b=2XkKSOYnqlHy844471IFwLWWucIMg20RGogYZjKTSqq0cof8RaR6xvvIFL1G+XlwVy4F
	 P/yOWalOeSVZNo99JEZtFtMpSwEVbO7XYYfeZh988b9GM9xL5DnZeKXpZLGXnVQu0hqLJ
	 B4Ot8ZdVwb1IZs2lC4xe2PgOSTQ1MgOA5yC8fWLfHMY78wjV22/rfRjlQVfIhC0oe98/w
	 Ema3i0ZCt9jcbLDTDZ9By5ewYsA9HgBN06V1YsNReNYCflZbBglGDtmh9oMqeNaBtWdv0
	 2q2JWOx00epnNj/jvOFfbDfooDjDjCgSYnNGJeRxcB59eTApywBGhwlWjKxfQdPaRHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836903;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1nqVOWrsouT5Kmbu8JYHjUGGA01XzfT+CueF5glbNYc=;
	b=hNIzgSJEHJ56ZkFfEJCyKRjqCEKHk8kDDMhmvcD9FfT8l6MSPO/ImS4tX6+9/R35SzsA
	 /1i2/FSSfFQbr7Tvcu/IDdxICd5gl9wQtsY3vZz/gdmfummUhdV4oj3ysPzQUV9I4jjBQ
	 6iGMLKz77V6pMlTuDgrsb/OqwAu63nTc3EmSPLKn2Wcsh3DX0DIjfSjHtSfMFMtUqUVqc
	 EVp247BE5rtJ34xPf4q9N5OMhbHI0HhstPro0kRyiVLSfY7LQvy+JuBObkkOGjKQ1keI4
	 8EmghHihMUdzsDrSOxKPn+s2RcnWO14NBeAngtdtGorwEhW4+Ib51yYxvyxmN1XdYZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=loilYiq6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UoMTJso6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3A1606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A3A1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=loilYiq6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UoMTJso6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aR9M3666122
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:08:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=1nqVOWrsouT5Kmbu8JYHjUGG
	A01XzfT+CueF5glbNYc=; b=loilYiq6KxEDG1oIlSfqr7e9zyhLYhguy7FUdSyi
	0ol33ffoqwCVImKdHK9ULAZ2MpZ9Pjx+AwcNkkJJHq2INMXvDPHr/N2QGskuQ3Q3
	tV03VmlBafa9ZDepk7pVEqq1uFzm0tLl9PxWdAt+Gkcrg44CLPV5ee6Kp0KQjKua
	gyJNQpEGEsCicWCxHG/iXVcarrh/+RJbTjE2A1rXVRrI4iafJz9jFlenDabpP1oj
	syLJuyxRDPgl1f6gq9b0g7WAaQmmnuEnbZisoLcDg29On7awzcm7UVokJhWtdILS
	kb7IoxQYyIYFxwX9Joao53n9K858aNatJgSeHfcGeUEw+A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nwdy3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:08:21 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso3762969a91.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797836900; x=1798441700; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1nqVOWrsouT5Kmbu8JYHjUGGA01XzfT+CueF5glbNYc=;
        b=UoMTJso6xVOOomP5q08sXmZWIbCrdjF3LSjC7+04ixXAFX4wbIZsFcTArwLYxxuZrq
         dRxNRTrdZr5afs5bhtPBRQ4ehxg1Ombcmn+HUuqclmmBe3j9rDFIKTKvaGn6xqXVhqH0
         JRKjh4jaP2+AaVFaMNSTuABYVciDbkEsJglb/UEzKZNpvCpyYsKueJ/0Nq406c6vGLEi
         D3mOPzXZhjBhWjyB3skKcRCo/IhxPoKy8yoWA3GOmQzefLDDkm4Bd1atSrUF3Wvfk16u
         sAJeEGQFt81SvehStfGqeMO7YzYEYoraxgWB1w0sHHkeuAg8pxj7H+F4ah8gLAuYrtRL
         Wjvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797836900; x=1798441700;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1nqVOWrsouT5Kmbu8JYHjUGGA01XzfT+CueF5glbNYc=;
        b=l/KtZhn8sL1APbfgXeONmXrScFXMPjdr8CxmiwCEwZUM8jEBVGzuRZsrHKSz8Sk0hu
         zmjh2c9kXMkuzsXgUgp/u5BzKp8YzK9XEH3VN9QgMO6S5eCdkqY9Bk+uXl7Wg3nXf+eY
         RsIaIWQ6YE0rMTABhayIiDUneAGdPxgJeZ4fuQaIf9bghbl3Y+l5/LuZ42FehRDfKDlq
         vb0UMXF6LVsIO2+4GNrF3HGlFC4JfuJbHX+RQhGTvTgiDs0J2F3V3d+qWifRixqk2+aa
         WQqwYy3fJLUuaVeVuErV1W7/yhEieEuiPJZhTqGNmmnpEtQSSX9alaRXIWciccEt0LiI
         P9Qw==
X-Forwarded-Encrypted: i=1; AL+hErGGUqYLS/pqua+ZpFVVN+gcC3zgKQnx21SZkgIDJd1MJlFAUtfW0NHEE4Fy+459zjB+aT4pOiXAv6iI@vger.kernel.org
X-Gm-Message-State: AB4q+uG2MeJw4btZvJrNE7WIcMk9Zv6LzaCxiAdX+hdgdYDb8O2N0s/b
	21MC0IU0IfA0ztL8uBPdD8W2Llpeyf7/+BYs7BvDpmcjq+UXe6b738QvFzIG+74l7oTmq67ZPI1
	1FG9KGeEQ2n/Smg+t1IhcoejC53Ycvu7RcvligomLAlWbj00FMu0Gg6uKgW/1vRY0
X-Gm-Gg: AZFdTZcJQDGMiC29PW6IEqvsmmjMimT+KvPJWlQcuhJaLhd9WfWDjAGcT9kisXKH/yk
	0hB9Ivx6AJylIbgMxTW57cjucss3fZgIRceBg4m6SbA3+NI4qaYkrdwbfsBl4bWeAY/uejkBBQz
	0D3UV+Sl6ZUMqEbz7zcEfmjPnol1bg/WYgvm++/35tK0fMyqEY9kQdUEkslT20+RzVYCliYP0gQ
	t2oOBSD+/Bk4mtPPmrzrKAlmK9ZSu16RH7CVxkFfi+pFMNaqp0Xw4B9Y7rQlDuVu+YNqnkzC+7K
	NX/fwKwcY/DD6jUZLIFYNHntORRQ/ZvnwqzO/mHnKMMJbnQLyM2St/4E/X8VzSjuFi0XsONFax0
	HvcXkCqqezYUYBYdNGNyFU9PAhFVco389dVugRFhRyy3xuDImhYdAl5SCCg7ssOp/km92UW8ypZ
	PWDVfqNlVKyYBtzkUX6miW8xmNqQ==
X-Received: by 2002:a17:90b:53cb:b0:3b9:b5d0:5eca with SMTP id 98e67ed59e1d1-3b9b6a7627bmr4322867a91.60.1797836899954;
        Sun, 20 Dec 2026 23:08:19 -0800 (PST)
X-Received: by 2002:a17:90b:53cb:b0:3b9:b5d0:5eca with SMTP id 98e67ed59e1d1-3b9b6a7627bmr4322852a91.60.1797836899517;
        Sun, 20 Dec 2026 23:08:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246258b96sm4591101b3a.29.2026.12.20.23.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:08:19 -0800 (PST)
Date: Mon, 21 Dec 2026 15:08:13 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
Message-ID: <ayjQXbWGSF0i1vPW@QCOM-aGQu4IUr3Y>
References: <179774152738.10793.9216951725057115256@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179774152738.10793.9216951725057115256@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b28d065 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=amYGazbRMDbzFMItDzUA:9 a=CjuIK1q_8ugA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: HXp20wRVHhRDQeUwpen4CdUapJ3pzs-0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX4zT/gBfk7ELs
 5HMQj6t2ZCKlNXGqjNLOiskyO0zzbgc9qpcKls9OCRvB++lXfBncQ7Ak21yYlOMx1ZaEeeIJQdz
 6AGB3rhZslT7pQXsq41+Sd5bahgtDN+cYskOL3+nzpx/ECyQyy6+6xVnLZjeOq9FXpfu/gtXQnQ
 kmKcbk5BGLi4FiBn332sT0c7kSeVntzBivkNd++VU/QzspmVPOhM0zwRMhXXNX7oXqcTYumfb0x
 X2mBv4+fvKb+hMPNrK84DxMhqolH70rfaAabhuDvtduBS7YCFpgQOZPYFYBgnYv2XoC0CYAI0R6
 0qvlhnFUML4mJ0tS0OG6QbIMs1LXaIUqy5UkaeU/XWmWN6hrDwbrOWKGs7NVFo5UR4Fvp3gq+J2
 OrkX8FB/eOoiCvMxwxI+EfQvTaIyYPswaxxjCTXGasOjEwNQS6+dbwlmVC1dzObDGLmeMWKfNCg
 VLbYtuitH8UQDwyAO/w==
X-Proofpoint-ORIG-GUID: HXp20wRVHhRDQeUwpen4CdUapJ3pzs-0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfXyPp95c6gAWbg
 BjWLodzT5Qh0PqXCKjh8O+fjdEkH+WjElrT/t1s9CO2+uAhf/JsYKqyfQmai3tFmJuBjucLV+d1
 ISfNpHShtA2qfiGQF715lQDOa/KLIJQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210019

On Sun, Dec 20, 2026 at 04:38:47AM -0000, Tyler Baker wrote:
> The CRYPTO0 BAM on Nord fetches its descriptors on SMMU stream 0x1689
> while the engine moves request data on 0x1681. The crypto and cryptobam
> nodes only list 0x1689, so the first request pushed through the engine
> resets the SoC.

What is the setup this reset is seen? I would like to reproduce it.

Shawn

> List both streams on both nodes, as on other Qualcomm SoCs, so the
> engine and its BAM share one IOMMU domain.
> 
> Fixes: 5e97460df08d ("arm64: dts: qcom: Add device tree for Nord SoC series")
> Reported-by: Bartosz Golaszewski <brgl@kernel.org>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
