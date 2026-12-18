Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577742;
	b=f5iVQgJKg+EJIxgUwLthTu47pu8Q24uNXHrSm0PGRt1B/JkR/UNngVtDdoZz2RybiK0H
	 LM7N3n5BvUhOgTlXGg00eEtPD3Wxs7xNW4jNpDjRbSKsCa0/GMjFqvN1MiOXpHtVhgSSc
	 rzYlhNVi9Or2G3UCOqVcNxxy6oRyx9SSP+Y1FwuFvXpygFUG95usQ7vBk5sFDRrnW6KlF
	 81ytXLjS89tIJRz09KHZLuYf9zzVxg3QbjcOWvtMz6FlmvGuV5OxVY71Wor+0rxG84jux
	 Sx7Qrfdp84fhBQRieUAF66WwmV6Ou9iY6wkU3+dTxcpp3zbFLR2/1DXAlzW6w2m969g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577742;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QC3dvqnpnlcADyx84B6hV2C33ddqmyrewpY9AxK3mQI=;
	b=wGMllW440rgx8Aj52akoRkF9HsBgomyIzXPvd2aN29t8Bk/R1enRarQiQfkhSllzBxco
	 ExqzeYPJcDf3KOe7j15LiyTi6hJ33246AePIbaH1iYngBjzr/1nXrAviBy/RKOQEyAG4h
	 19cYeN13IVl15AghDJys8MgdYDrjuUiEtmJ58GC64hjSa7dxYy0kkiGAT3d1y33jb41q1
	 jGt56lpQrpoATEo2NhHlhbo2QDOfCE7/hFU0Ie1b1tB1RbxjBXDqknK9IssFLPEnW3XDB
	 sYFesmv42vg8uEgetqWxx0nibUrEOaZwPI7atkQXNcWDcX95PqSLakSkS1Fi/gzDkrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bf0eIPIL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="D+eMM4/I";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16715606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16715606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bf0eIPIL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D+eMM4/I
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4A8Yw3608845
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:09:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QC3dvqnpnlcADyx84B6hV2C33ddqmyrewpY9AxK3mQI=; b=bf0eIPIL5VX1YdX5
	vzR/ieHTIICLid80d8fH0YbMRFW5obbN7+VGKaeOi4nb4qJI690A9PWAyX9vxv0B
	+LErz2lw9Phsvhtb24TwpBaKhhcxo8jWAKUBEvIzCcRLvh1a6P5l/oMb7mb1RHLr
	ks0a7r9n/r+SO0RY8sR869qRquJGAHyde/yWBDMgdRN0NJcXK3liJnqsicJLhK5H
	dk7oQaF96FdAGf+cP/Y8NzV88c/38nlvcTjN6mX59KthBOEWZkmn71RURJ8DOtx0
	URQxE9sjpPjvgRWOCyIXNNsgs5e7zsx69RP1Dlv1qZi+KKijdvR+jxh8naFwNGlo
	/J7hbg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp8nhu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:09:01 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1b324c797so972656a12.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 23:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577740; x=1798182540; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QC3dvqnpnlcADyx84B6hV2C33ddqmyrewpY9AxK3mQI=;
        b=D+eMM4/IvPu9ULaSwSvsJ3TjS18YxbtwFs6rvBNBdZvsyRwwUgH7axhcma6z2By5KX
         jP2s0Ugg3FanwDxYqDmH1yqAF141tp+ibi/2NMHTMBF9LvSNUs2VFjmrhb2UK7gjButu
         qEWhu9jGbyouFQJZYHmXQGE1iQTmdmu2bfmnH812YEmgfRmeJ7Ux6cvJL8K4Sfejfyc6
         NqwEdOwXJ47Y6j6fUm9r0hxorRGGtACLxzOlMZqXEXXRgsdtnNcRubr35KmeOUwDd50T
         wGHNVsDGytqJ+EpSByy11+9TRaVfuoWAW1oIg2dDm2qFX1VDeMk1ULq93WbSykbOHruf
         yS+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577740; x=1798182540;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QC3dvqnpnlcADyx84B6hV2C33ddqmyrewpY9AxK3mQI=;
        b=b2a8JJ0i1PWYVHm/NuKJJf6ivDu5qo89g8Eqb7lhUPwwDx65Xx+01tetI8eUZ98R+t
         3rzoSNC+9AfZv2LNvk1mCeE1kBK1IcLUpMvesxzh+aOaHjqi/1vHG3LcVhKIbl2UdU5Z
         4I5L/AjEAPzCXz9oSwtIYwvCWErpb60aYPs4pIUGT5oF9FhL8HJV6SdOzjB04L/1kZXR
         TBjAS8OIUOA5Jh0uUgq05fCDhhTHfoqzPRGoWnFBbSMVYLQlZw71wHb9kuWAfFZfO5v6
         mC0q3SWuTYle0wHqT6VePkM8iltv4TRxypsllcUV2mreYq7mk8bdiVNxRR/Imr1Ejeun
         z2Fw==
X-Forwarded-Encrypted: i=1; AL+hErHmXqaMEqa9B4pGdysLabQUnV7H+Jfws5tb8en3F49vuIJwhvxMywIcmAZdjJh/U5RU7TQquiqWa6Ck@vger.kernel.org
X-Gm-Message-State: AB4q+uFlVAa1ZBrDR9och79I1eJtncS41F8RzcASTm/7AkkN0BvkD/2O
	j7vVML9ozwKCj8g6z8gez32p8bC6Uq4n7hlNhR0hANJEac3GNkwOPcbgk5dlCr77eZPWEQTg06q
	6uU0j8W/zM7uSG8PNfAYnMU3Ax9bg790dsgTs273uQ3A5fmwvsJwnBi0di0VJrrGD
X-Gm-Gg: AZFdTZfpa0/J9k6HfCv44IpsVHJbYDZXkicz/b37DVIoCVhKJk/B+vAlNcgXK7ELeHV
	DtM3JuHlZKjRCzfEOI/NvLqVmqA52A2rf9sSbvR2wZ/gj2I+LQWhbvYMx/d7i8jPNu0OChIHwhp
	Z1MOZL++74uQCYhxibZRsLR2wrk5lDsYFNol700gY+7ELA4idYXyaNTWQkXrZ1/GRsMA8jNx+Ya
	I8ZKqMMdYmxbAOPtATtDCFonzWu3xFEOW5LIEM5fOADgOwL7DNGAIYit7KLdK6FwSci4EwBENrX
	+x+ckeNIXWVXq1hBt1q1PBTPffCpP4PaPbH3jxcqwPub7uNXWNre8y0fZYqweC4o8XBNClCPzgL
	jaEt/fWo5yrdEmzGUNbGLZ0xRKimAyUfY9CstwcQv+/6YU1GBuHSNfyJFm3m/d4hjS23LIt8Egi
	srj4ooa9GO
X-Received: by 2002:a17:90b:280b:b0:3b9:90f1:d78f with SMTP id 98e67ed59e1d1-3b990f1f37amr1071434a91.29.1797577740351;
        Thu, 17 Dec 2026 23:09:00 -0800 (PST)
X-Received: by 2002:a17:90b:280b:b0:3b9:90f1:d78f with SMTP id 98e67ed59e1d1-3b990f1f37amr1071415a91.29.1797577739818;
        Thu, 17 Dec 2026 23:08:59 -0800 (PST)
Received: from hu-mdsor-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db5590bsm1277661a91.4.2026.12.17.23.08.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:08:59 -0800 (PST)
Date: Fri, 18 Dec 2026 12:38:54 +0530
From: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v20 1/2] dt-bindings: bridge: Add Lontium LT9611C(EX/UXD)
 MIPI DSI to HDMI driver
Message-ID: <ayTcBptlxKLLIdDs@hu-mdsor-hyd.qualcomm.com>
References: <20261201-lt9611c-v7-v20-0-fbe0e5581b4f@oss.qualcomm.com>
 <20261201-lt9611c-v7-v20-1-fbe0e5581b4f@oss.qualcomm.com>
 <sashiko-outbox-242642@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-242642@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfXynwEoF/pKvW4
 iZEcvSSMZvDdzKwloRDKadw1BNoynwEu52w7FBRSQ6fnrwx8JcIlm0a+oIZTG44koxLSPwVbt8H
 quhWA/VLgZmfFAwUHKH84plpVC8mlls=
X-Proofpoint-GUID: 7O0bMy-UjzsCsuu2fRUPATVtnRNDaGlt
X-Proofpoint-ORIG-GUID: 7O0bMy-UjzsCsuu2fRUPATVtnRNDaGlt
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24dc0d cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Kz8-B0t5AAAA:8
 a=lzITZMs6j1ye8EzRMbwA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=x9snwWr2DeNwDh03kgHS:22 a=GvGzcOZaWPEFPQC_NcjD:22 a=RuZk68QooNbwfxovefhk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX35Qzsq4BltPh
 /isaiFLjyvr8SAzXX4BYC3cdHuUlWnPOuVHJ5qrtCyCfMPX9KSiQ0GX7VbxjbNWmN5tVnrl1upC
 uq9FDBPDFJ+sIIhjjqmWrs4PfuJ7UJZ2bmFKSuvC+FyeEZsQdsi5uqKhEPZHYg1SRhGLExYsDkR
 WNeK4pYdYHxoXDsoM4zPXPQmryfrdqtIK9Ew9yE1Eh1ziCGSGrpM+xH+DIR8YccA5bMAwAec7XL
 eHr+ZlKzaU6QoXQ5yEowet03DEy/4jhNV842/wj9Uz5Z42DXWPsZ/Ppw7P193WuJYYpbThqBRHY
 0WaAZWQ3Sne5cHxibRgv5OTwml+ErHcfl5v0qwPCzazoK0+rnG+n2Zcs3vPcT98KUcXa97alhSi
 jmpx4S+L96J5b0gMaMUaT+9AoRmFDvl0Laugetm04s5jfJtWFhwvYVmsZTVs4HzyGuvzd7Cz/ug
 akiE95C25whGkuz+dig==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028

On Tue, Dec 01, 2026 at 05:52:42AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: bridge: commit subject inaccurately states it adds
>   a driver
> --
> 
> commit 9f4b0267a00ae08ae9a20dbc6682121a445c4baa
> Author: Sunyun Yang <syyang@lontium.com>
> 
> dt-bindings: bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI to HDMI driver
> 
> This commit adds the lontium,lt9611c, lontium,lt9611ex, and
> lontium,lt9611uxd compatible strings to the LT9611 device tree binding
> schema and disallows port@1 on the single-port LT9611C variant.
> 
> > dt-bindings: bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI to HDMI driver
> 
> [Severity: Low]
> This isn't a bug, but the subject says this patch adds a driver when it
> only updates the device tree binding schema to document new LT9611
> hardware variants (and commits for this file normally use the
> "dt-bindings: display: bridge:" prefix).
It is ok.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201-lt9611c-v7-v20-0-fbe0e5581b4f@oss.qualcomm.com?part=1
