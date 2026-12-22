Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951207;
	b=hMuN3Qk76PyOtWGW49wzZi8/yUrHoL4lpwVvlUdjN5LqCfmeW8HEz3q74UruA4YDHDOA
	 M4oDVZUFfWXVwGjBFk4TVkM8KKtp+DLrpmbf9Pfei3CLLF5w4SrtMblUgXKSBO3+VAP/6
	 OvHfle0BiqaYjBIZx3uR9iRS4Xeb0fGqm4QmXL2O5ZBW0eQPTw0jT7431sDS+rGzKnyVO
	 BQlVmHM+MQ7WtRxLgww6Oj++/PmTOiE4yi8cKqkugIa0tAgAetw6pEn9kxbpziTOgRIM/
	 4e3Ik1gC2qJ9iGAf1Xi2oEBrwd2uhiuZAJjXW4JihptlC49BfIPobQQcymyUV2FeScQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951207;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IJ+TNmiYT8YvAdQWZJXADRu8RsAed/jdJLwfG/HL9iE=;
	b=QstYXztJssdDEaGlcdNyXmP5Vh9s54j3xCNUELyLnXPwRJBWc9aUHqsqhVR8RxEV6kzy
	 9kuVu/OQ/AOE+r34Z433F6dVi4/xfF7Km9XaAceF2rTOFLqIxLtCSXBP6qPgpj+8ybFtE
	 xXYO98i3NSqUnkehwgTlKavp3UvaWSp4Fei3WpqdYHEH2Z7DnZp7Jo5ykYJ9DuFgOn+Nb
	 PaZxNXUNwzPKLbirtX8iTWVd4+hlOFBU1MVbRrp4Yh42Htu0jVjJ5eCQGFi0JhfaqHZRn
	 k31Qp4pwxFV/RMjqD9XKHnvBTrPxGW2dFs1zCN0WBW8vak/1eJEUyB6U8Ovg7dFH//A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A+4JoxN0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dD946kse;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A8E606A68F
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19A8E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A+4JoxN0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dD946kse
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELMT62350540
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:53:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IJ+TNmiYT8YvAdQWZJXADRu8
	RsAed/jdJLwfG/HL9iE=; b=A+4JoxN0O9WqPCh5Moupqt6mGRcFchwQXJreyrZW
	9SOo6DMq9vtY7vXyYrAGbylMyN7RrxWExoC1ZDU6b8G9gesUS7i03MJZ7ZNrPZoW
	7meC6CpnVQQAMNWCNzVBDgFDg/b8ukgwTeFYs7LaI0ZHr/AUvKnsUZnNjZMAWJ6H
	JedxHmksdspa41MLTS+/JVKkHscAa0N1WNVk3OcCDY6+js/2C0Y8PbHIly3g6VRd
	4bJliJUyk5yC7JITWNhx95M0/0QcS/BpRWGG3JmDFcN6FJ3bAQqb/5qoQXBg9yen
	klfHIdLUfMCzpTVwT4YVvYQvBn19mMyv7BB98+d7qWjL9Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnk746-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:53:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37d7so184150985a.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797951204; x=1798556004; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IJ+TNmiYT8YvAdQWZJXADRu8RsAed/jdJLwfG/HL9iE=;
        b=dD946kseTZ4piXTF5xjzjkyLq06/oNNPzljCgcB5arpd1wGjASMnBPEJ3N3gQjNUam
         ZNe4gXrEVvumipQIVCrC1081Cv9KNCizOCcUueovlFn5uGjPZJsr0O9W9iGmJGNBwjaw
         +we3cM+j8DKzPZrsw6dGUwshgWzZE1rRsMCu83hSCNvG3VulgCrQfSnjq95DaEDIcWmF
         lFTjKJ+tVY4JJj1NFGbTNvkusPbKmr6UZ/UmSk0mCw4p8+PJdElV8kq/yeHoF65uD2UG
         Tw9XPvECuHgGzV81EF5cMtagQwGNzkSFzvo20JZZIbfDVJmkt9d/FASA6+DD3CEBMvnw
         z1Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951204; x=1798556004;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IJ+TNmiYT8YvAdQWZJXADRu8RsAed/jdJLwfG/HL9iE=;
        b=n9wWJG5fe53iGI9Xq/aqP0XWsVANzyMDA55L8Wsvl+5GgnbIM8nHPGGksLhNeXMHg+
         BuCqQvNEqA3Ise5PhEUBh3vpU4PZt3og2FQyY1zGXTdH0/NsJ7ydeTTdiycspUwcjHeP
         mnvtuHRJPaJqX9PPmmaFCDSGRl6OXAjTSLNF/zxKebfvouWyZILNVZDO745qC3EEY/oS
         U88lxGE6Fib8jRapxzTGoYLSaZQOOzK+/DEDCrLeJP7sxn5Kk6bGtXHdHanaIOFQXHbz
         yWeFBdQg83vEAbBnwJaDqChdViccfIGCuVNcxmKB/jLFxDoWd1+yR+Mc+xKra55Im2RZ
         1qqg==
X-Forwarded-Encrypted: i=1; AL+hErGRwFJ69/hle/iIHhSd5rzRe2GrL/Ruqo9OIA7skgMsIqX4rKgfzMsk9oHbFmuV3OIiJNUD0zMk8vQz@vger.kernel.org
X-Gm-Message-State: AB4q+uFnlgx9Zep60t8k3S58zBpNYOD2kRp7dtsx5RefIn6rmr+dPDle
	TJg0jDzcq7sGjRzLZ3siUGBm9xl0qNzsWl4bv1oEe7SB7+F30XcXC21Ao6wZAJbHn2Phax4A/Fc
	NZ47IMxd8n/eH7KlEy4JIjum04Z9LGLHU8kA6usbv8cx48WgUHku9hTmLN8sx9ncz
X-Gm-Gg: AZFdTZexOJa3C4mcXLefzMh5d5rtVCaTWbNaOLONdHr6gehgAxbxiFUTyE5/GCNMXqZ
	Jow6+k201u44c09Vxm7S0FoYyfNAcCjx1y2ZtH8z4hM1Xgwx3H3d+I7LLM4gMklSu9brO3A6Ya5
	Dv9JeSbriALeSlcfrrx1kWaIH9IouaaVYhJKEOKqo7FzUsqivr3CMPPmWSc1SFkkmmV6zbvSFE2
	CHMUUrbVGrFrSFQ54TvlcgY4GvH4vhepJFbbWhMy7ysLNXgC+pj46FHSUEzGstGL5RSKlBf+NBv
	fkqGWU8rPbvLdXYgwx6A36N7fOooTYfUID2RBSfaUk2+UYRY96z+YnDOkaTYo2Qs2HFpkTe+XCf
	ladDGoqXBxvGU3gkVyLRTNYgCNAoFDDSm7MAI2rEknvGKJ6+H3NX5YanFQrjpjY2H0VPnrvP4KD
	JD8m6y37YGs3HC59l2E9pNSro/CZy0w+B/RwV4Om0B0+QtPfQGeLujyZ/SPmNFjaWjm6YZuXG1
X-Received: by 2002:a05:620a:4506:b0:952:a916:a06f with SMTP id af79cd13be357-9562c00417amr396872985a.22.1797951204321;
        Tue, 22 Dec 2026 06:53:24 -0800 (PST)
X-Received: by 2002:a05:620a:4506:b0:952:a916:a06f with SMTP id af79cd13be357-9562c00417amr396867385a.22.1797951203846;
        Tue, 22 Dec 2026 06:53:23 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c591da08d2sm1241272e87.19.2026.12.22.06.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:53:22 -0800 (PST)
Date: Tue, 22 Dec 2026 16:53:20 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 Pixelworks PX8618 bridge
Message-ID: <q7y4qzjnmtl5eopwskgzhrlwfvumr2igw3pmcyi3s247eu5qt5@6zwix2rxd5lx>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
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
In-Reply-To: <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
X-Proofpoint-ORIG-GUID: 3DyE0h8Mjow_HxahAs6gjypM0q2o5Gxk
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a8ee5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=09Yf6ZCghIuzbm9d4P8A:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX3ykgRholWkiN
 fzrQSsJYBD7S9qdctkx+QWzBI4G1nd/GrLZbVWYw2i7SEYe/w2PDECIX7OHA0yDt391P8SRPhn+
 bNKNerjZavx21kcXRN+axqVu0iSLJfA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX5UM2RxMTrE1G
 hs8EXUsDFwvdr6EIVbvM+LpigOQARrV/NBqxaOnA9yasxlHtjCSwdRgM9wqhXBbGaAWlhiM5sWz
 qrPAKtyaL8Xve2/e+pBOSGdY5UzmMa9wB/VtnRtHfj9/WozJW/0FUIr0IEOSmi1lbMkwaoGZ6wV
 c9/N+YsiMFxUhJxTWts97AEiQRtDY+PXVkvKqKylfUM0N9S23m9ewNJk2btUWSbX80WtGKkUEkn
 nUOxpm08cYwRtBswHbplhBhj2+8zRKfPE1TZRL1FA9QMZ07Unpfw50C8DMTDYjOLkoFiGp9UcDZ
 N5ffX1zG8Alk8InlG6NrvKdM7UxqDRtFlBQzSagAXcvt953Zxc5tYdCYzmKXqKYqB/fz0kospWs
 rrAL8EYPK7vch1GEoQe6KZ0mdKe0Ad7ZSVu6hTtTpUxQ6Djgnkp942FgWvgIWEM8uTsBJCQL9Md
 b813xx3xc6btz6UCnhw==
X-Proofpoint-GUID: 3DyE0h8Mjow_HxahAs6gjypM0q2o5Gxk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220043

On Tue, Dec 22, 2026 at 03:32:21PM +0100, Luca Weiss wrote:
> Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
> and hook up the Pixelworks PX8618 bridge, which sits between the SoC
> and the display panel.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts | 104 +++++++++++++++++++++-
>  1 file changed, 101 insertions(+), 3 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
