Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589389;
	b=ZVhrMoDTKP8OXLb/a/az+37lSkj7BNjitXj/yPM6parzrFS0Lm8FqIVdAesJFLgTJpxy
	 zI7sXPgGHHwZOQ/hlNuy3L7JStuxRTwo0DesuwaRbciDEoqU4YuRAzwm2xD0OH72vwtHi
	 MHSA3IIC7YYc2TMQz9FY2EjhbHNzoqmB8OdUVto0709o6yBE/UB01vUM4FLDiEd6acQr4
	 ae6RJC8cMD7vojZqIcqAieTshM1R/S7wqq1LH5nabxRJgJkTK7q07h0hwPK3D9Ol/eRgk
	 YTcAhEyuWR+Y9zvlti4wXrunTemnBAiInrHsCXGdFJ4jVI4DjoURI+akdCVTIPGlEBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589389;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=e5d3UYAYQRmFEZlywJ1VswrCt9Cy4Ru/VwvO7NTcpFg=;
	b=PUkpK96Kg059+8/I5GoQbvnQPSHVhstS+nqtZJ7GYKgPvqk1Jz3CVn8Ul5RL+mQRBe/s
	 EDCMOZ4uWAPKIty6m3Idl546hKV0DbxOZBJ+3+KAgYDi8Ji4OeCeQPNA8/mh4LlqAdIf1
	 zLPrTHBePOPX8SqeZtsxZ+w4zcxcAjeno4E5m8XGv8YMClvHzkqyny3vM8jrFwXdwK+ht
	 V0na2uSDj8YGUyEa7NZCRcJrC3a8o2SHtMmeS57qiP8rOv6JhUsBVmcOosbxODONxWfmz
	 O/kXDVeRaNCi8qQptmT8lePv24dE5Q1oG/e4LJruHu49RDWvIeY7PlK9FrjoDBUBH8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ys4Ip79a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YNKe8ERE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD7C606A33E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD7C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ys4Ip79a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YNKe8ERE
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QeGq3767984
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:23:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=e5d3UYAYQRmFEZlywJ1VswrC
	t9Cy4Ru/VwvO7NTcpFg=; b=Ys4Ip79a3RY1uIhHlni9X7cbkXFQMfOK98AD5Cdu
	hvTFwIRKCg+15G7/eHdAiGEIwffpSPWgYdOKzZU1YEulDUgoyR/9hl5bPni0Grnj
	kveyAE6XVJHYaIUS+nYU+PvcnYTZRD6x1GHrlakdJtnmWyv0WtKuQ84dlK2xrQmY
	N5JUUPZJpcL/reuFKNaTrwKTCaqlWLfq/Yn3JXPvtiX4w7CLD8f46gCCnLAvDpB0
	p4kC2IPjWaU7X1/w/ixbu0ax3/zgaT6sOHOyuI8nfh12y3RgBOwDigzyDpbEP/5S
	HTHJuOyAypBU4o4eASWA9bppa4L/ScfvndX0LKh9fhaGKg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90v8vm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:23:08 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-946038e22f5so431948985a.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589387; x=1798194187; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e5d3UYAYQRmFEZlywJ1VswrCt9Cy4Ru/VwvO7NTcpFg=;
        b=YNKe8EREq6xPXOhBA6MgPux8ZmSPgh6+1xAF62CwK4Su7kSjBradXWulO7fOnmgj6S
         QJdBoKEXwQQy+Kk2Uwhe1TxUYtZlQ/Ju4h+d6UsYtpDp41iqNbByrBs0SZebiiIOkRR2
         HWtMp0aYXJ+J+ECAcx7xKzMTMoZrUJqII0eyoJ4SDYQmCUmDj4np/ZcUeZVNZTp/UyZO
         OgC2WH69vhgf+bAoxJWswXzBJmXu8EfL5u9TK4cbv+N62YuBTjw6WvkNH9JF6mZGKhWE
         z7ylvnEcAVLcWrZhUsBrQT5y+WOjrgjEsHyqMD42gREfZOczGTIVL5MKP7akKKAGEhKZ
         +Trw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589387; x=1798194187;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e5d3UYAYQRmFEZlywJ1VswrCt9Cy4Ru/VwvO7NTcpFg=;
        b=BfO1eknDdlB5ZMKmHbMUOPt82w8Y5FOK7fweGzwFm6CvEWBT5S26FalNloJHQwSVT7
         5Vs+fK2GGgfJbgi5P86L6qxcUurqSbZUofAJC1sqC/TsRWq+AzaGIJj1riELCKAurH3K
         rhQdSa7K2kc2ITTVORnL4QmsQxueXvuvKv2W/Aa8XHKW7QqAkD4ZcddbMhhiURC9RdKo
         Z8bc9Oq0So/or1DWA2qyJgKqxMDxgXdTfvoR05LIjSI6bKe6aPLax7w9tX7DHbJgz2a7
         CHP5w0H28v1QNrXnD6HsN0IthMFa1Hl7DarSFohC8zMes0fjlDQHL7gYTXDf6WuHnagj
         33+w==
X-Forwarded-Encrypted: i=1; AL+hErHaN57uA6cilpBuAU2f6NPJx+jyIAQecEmzZ+Z7fQ6WYd3PPioby+B6qWu2dViR/sI8eocb1QrzrOn7@vger.kernel.org
X-Gm-Message-State: AB4q+uG2cxemZRDOzHW+84xsw2J3sIqc8l7k5XMlTqJRWYNkoUerFNwc
	Qryup7zTbcr/OBO+iNsjSMZLY+EMfstmNFtTkYt2CNShlEduMt4JbFi4qfIY+2+19FSf/SjFsRB
	73pXxrxEKPSB0K01V1it+rJL5/aN6dADeFQvNKZf55UCCUelLJMtqdjrQNfEU6I/1
X-Gm-Gg: AZFdTZepNn6mIGC+X2fTlzXQ7LFO0aWEWV4xiwVB+tDONukVXkKssobe075WAB8l59w
	xNQ5GpqTgnxbZPPlubb82w8ZeGF7gso2o4Bu2biJ9+CBANCRpeENmwoPf3PdlRHQ7KG5WQfchDv
	H8dR0es804nvUsHGjBbEQna5hRJjCSuy3tn2xKd5D0C+kMsCGaddORGM9LJZf7v1Mk86KRcci9d
	Rimt8vbaLtiwFXzN9MXOlIZHnx8yx3N1lWPHs/f8tSflYd93lu5tDXprAYpdG7X1+6/gMFTOyQ+
	zBqEKdtgW5XbhT2YvqRJk9u9o9x5Z8fRfFvW6hCDieyUsARpybOn3aOpmKqGNzl36C/PqGtFtO4
	SjTkSo/eMKyNUkPYnXrjEfRZOL5GVgP+6HoCrgCPIjpB+2BdopJNNHQ829UaC2L+uR3jfAeLI6Z
	yyD8DlaEWLLf5f4+CIqzmshb2zgOUxEF+baJAOtDWoalc3zr9p7oC/Qpho7FbYkvoktBQSw8Y5
X-Received: by 2002:a05:620a:4447:b0:949:569a:a3fa with SMTP id af79cd13be357-94f11b00712mr880057185a.25.1797589387055;
        Fri, 18 Dec 2026 02:23:07 -0800 (PST)
X-Received: by 2002:a05:620a:4447:b0:949:569a:a3fa with SMTP id af79cd13be357-94f11b00712mr880053185a.25.1797589386618;
        Fri, 18 Dec 2026 02:23:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027240dsm2378034e87.9.2026.12.18.02.23.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:23:05 -0800 (PST)
Date: Fri, 18 Dec 2026 12:23:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Arpit Saini <arpit.saini@oss.qualcomm.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        devicetree@vger.kernel.org, rajeevny@qti.qualcomm.com
Subject: Re: [PATCH v2 2/2] drm/panel: ili7807s: Add WLED supply
Message-ID: <sugcn6bus5zy2jpmxzq6ozdj2fjkorwqnwbhcutrdrg6d3orwl@guzdrnbi7s54>
References: <20261207-wled-supply-series-v2-0-8bec8c11c578@oss.qualcomm.com>
 <20261207-wled-supply-series-v2-2-8bec8c11c578@oss.qualcomm.com>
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
In-Reply-To: <20261207-wled-supply-series-v2-2-8bec8c11c578@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: yDxPqolSBEqyJMU1rItPMHSzkqs8zuAq
X-Proofpoint-GUID: yDxPqolSBEqyJMU1rItPMHSzkqs8zuAq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfXxH35E4PqYOPN
 UvVZYag+jo4mdHp7upt3lMk6CHUQUBHxD8o3MrfIhBDF/FDfLpwnJ+DASlvlUw6/zoRKW02wVnV
 EUTKtezVl03g9FArANGzEhN1ouPLu2AxoK30Whw5Fyzxh6j6J0uKvLxrBbNwQWW4QBY+h4O7xGv
 IP7Oe4taGLwHgQ2eLeJcyqEKm6HDoxMCWZVzDwNJQNQY6XBhW4G3XEKl8pLBMES09c5Q7B+8fi3
 ALjaAlkNfKGjFk6vMn6CGagQ+NQJZsLyCgZsx299hk09nTv4BuLFEn58AIwO9o0yUMshzvuP3LI
 KcU8rNqvNJmwXF+K3wsURkPeKa3MeOjfFePB1Q7lHh3H6vShUjFE6lOR5CZhyi5hvLZAGEwOxJU
 DtDUfVUKsl9AgfzYjPteT/oh0r+Oo8Rw4w3iTMhnpSagvCEEFKzSZ/XWaNpiOsy4qX7I9EwfMHQ
 tG0cVDm/U7gVR5/Jd4g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX+EntaAhonBhc
 VrKWZY1a04HN12yGMhxdKVkSPHqL+flo1nUxCFnrLw9j3Rnoh3cGU1RHWDKsNkE9jZLC+YhDpDI
 o4xk0Lv4DcT8oggdi6a3TV3fWCsmy6Q=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b25098c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=1UDKoyG02TZBCFM8hMMA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041

On Mon, Dec 07, 2026 at 12:59:30PM +0530, Arpit Saini wrote:
> On some boards the panel's backlight LEDs are driven by a separate
> WLED driver IC whose enable input has to be asserted before the
> backlight turns on.
> 
> Add the WLED supply to the panel's bulk regulator list so it is
> enabled and disabled along with the other panel supplies. Brightness
> stays under MIPI DCS control.

As Sashiko commented, should WLED be on all the time or should it be on
only when the backlight is on?

> 
> Signed-off-by: Arpit Saini <arpit.saini@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/panel/panel-ilitek-ili7807s.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c b/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
> index 12b491b0bca4..eba74f2677ed 100644
> --- a/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
> @@ -38,6 +38,7 @@ static const struct regulator_bulk_data ili7807s_supplies[] = {
>  	{ .supply = "vddi" },
>  	{ .supply = "avdd" },
>  	{ .supply = "avee" },
> +	{ .supply = "wled" },
>  };
>  
>  static inline struct ili7807s *to_ili7807s(struct drm_panel *panel)
> 
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry
