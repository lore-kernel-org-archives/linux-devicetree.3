Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420875;
	b=MCMqhuXMhZJXK9byUaiNYuoU7JxFDUDvW8B0AgUQuf8A1fu2h9AhdfvYVMVM4sNllJ69
	 1z03WmKz9sybutjCKD5q4ZJyURnSL+zM/4TbmrYQStLEjCVTl13QU0x+U5JtjeOecAljh
	 g9JuHz8I99MIO2aoKahYVyod34pOH709Cp4ocecJ2peOo06yqwmDLvYMvCYQ152vyNin/
	 ZdbDIPltBCzN2HKViAPc6lFvTU/aocCZw1aDKbckhO4NADDgrXSmrk1TBNY3JdgWypca6
	 8Aa6g1wz2hoClByL62tOnH+4NxjVi5HdmYzmZRqf2mhGGaw0BpLjTa6eZ5IqU2k+sUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420875;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rhZJTQk5uPz6hD+ml4xvZHd+5QMT5lyrZ9MZQ8vLiRI=;
	b=fr0DQ21UQS9wKfhgEvTvuxHw5KUyOXFnwHCjl4+TyTolz9CHYADQmD6dg1oPuMak+a7k
	 yu/B4tCvmnaIw6o99Ez1DnpzWEbc0pcPgYhC4vZTDAqGmiK1F5ebxIAbUxfGGP0MBav0g
	 IRAR3vj5JZK4yj+AeuyPz2586WgW+58Bay2WhbNcZeIeqE7n6vY8dvk3At3GQszGyiSzQ
	 zpWGnW9IMonuVvwn4R3lkDOcJSMsv+Lit6QfhgbvFlkYUvTjG7WKbHRewT4bPUFJwkc7L
	 PyuRzstOPSL+LanQjxcqpojR64tXRgGx8mCc3MQLmhp8A8Lm5HITyCMXwS8Jc27ixhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BdKy329L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kiJvUZ0t;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3194B606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3194B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BdKy329L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kiJvUZ0t
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B7pD1859964
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:34:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rhZJTQk5uPz6hD+ml4xvZHd+
	5QMT5lyrZ9MZQ8vLiRI=; b=BdKy329LsKYTuvLmbku+TbGWXRbPDeuovkz2ezIs
	1cTcbvYJSibmjXdSX7T8YIKsM4OEC079SjQqoAaOqlObidgDhPWv/OHARZYgM2Yk
	cgqRNP11Eie/PSkl04FitH24CRHnavTRTOxCUBLc1uZn1pXoJ4E7EFFzjoFHvNOt
	NIaj/RJlQCzwQFkYVsN6NTEPFG6sp5KqifsD+ks6956jPCbnmthTedUiaeQa0/em
	Ev0XLtK9cL5y6lFZZpXEGYmDooaxRDun+G9j0CFOk+JtsdxWUdqkR5X0ssIRwcPi
	jTb9tELeGJIcZ+IHXAB0aU268tKfsRRPbA8tp7/kbWm49Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53jb0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:34:34 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5602505b32aso18213141cf.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420873; x=1798025673; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rhZJTQk5uPz6hD+ml4xvZHd+5QMT5lyrZ9MZQ8vLiRI=;
        b=kiJvUZ0tJpoS/WeFEewPDi+uzdcuDgoMZfZDVbb66regOHl3zPUifvO6JOSadvkYvV
         cNQQODYVIyQj+Cp7vkbzMozb/y+D+ymh9c4jkaqmjL/UCN+5MHNpShNbpl++p8uCEpxZ
         ycTSATxyTapNoNJXYhseWQHKnSFM9ar8N7bPBU1TIBCUXcLRbRVy74G+LbhpO0XAo2UE
         iCN4wLqQSitk78EipHoF6OcnPNntLFa5nXY8dBvHKZJx+Juv+Fd4CXJfsqsdSbZrXSsy
         TVKukA77rf5yDcu6aD00EPIawIJxrZ1/s9rBAQYZUzzgvu3GmsZ4LQupGalLAHJ2q/xi
         yEjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420873; x=1798025673;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rhZJTQk5uPz6hD+ml4xvZHd+5QMT5lyrZ9MZQ8vLiRI=;
        b=heM+lXwCHyWThb8ZwYN2I2sGGRoyMciKacolUZbfh/NWV3D4sioVJwmcRW5g3uSdV6
         R2EWSvvNRL092WciVwHn6IJUNzYHNlv4q1xtZJbX0xu9ggvrorSHqrc6tx2MVTeQAHar
         CiOzVqR1DydEoQ5n5HRkoOQEm1Mwy4pYvI8+PhXK5tg7VVYvkSH27rGgnH6B2CHKNa57
         cowxnV1+9EEhj+JJb3hAHIJwx4GxjnzPXxj0mfDqxrCrNsYONK+9sJcY2LO5q5Gt0KG9
         TKuDvc4WhHTLp44Dl3s5PoMoUMHD3MH0SPb98pkjpAGT70TACpVziN75TUnWD+0xBxJb
         1RpQ==
X-Forwarded-Encrypted: i=1; AL+hErFZN5prUBsE90hr1j/+3Qj0cGQH4Urr3BhNTQ5UkGdNKZHC99pT+7AkRJTEgMs4eyo3fETxFUGQYTVX@vger.kernel.org
X-Gm-Message-State: AB4q+uFkCEUHHtuc/uU/QWkmdMvXXzgKhIwISD8XmBkovNg1EWPtQMq+
	y2J5E+XrywHcGoLE9IP9CD6zzX0B464n+Zquk5QqDXIO54uH5yA0tSuZ9WY9Z99sjSDRiMY1MyU
	ja8c9yC++qCxeiYkm5g+VUZrgIEjFanSpfhXpp+L4P7STvLy4kqzZLqA1Sq/pVjTf
X-Gm-Gg: AZFdTZfqS36Lx+33yR+MLJ1oxwiCbKXDOyikBt8DS4LZ9FPSecmLi45xD0A3aToX4yh
	Os5qb1/QZZGG7aHZX1Z4bfUBgKBHHkxvSEHcEoo46WMsGQxp01uDl4Aur+T9Wc3IfQCdJw7Wl7r
	U/lic+y+Bz6X5yNNgtZUtw76Zuofe/t0K6febfcABap22z6CG9FH6yBxTu02fPiG2LlIOu1EArK
	Ya4sKb58+7aneqOvIELOwN31qcI2JCr244dvlp6asHZSZ4WS81sNWRMHugSB6CC6mObUtUqIyIL
	YcUi7kutUu6wvjZjmeJXRvz5l8ljPniirfZH/yRmexz5H0UQz1K5O+nzFldYM73eF4U4xbOFat7
	7w3GlK8zvEpus0N2UxUblavCD76W618/7zMZEYP7hKts4xWEmHRiThyFnV3LPqEgfsIUmB1h9SY
	Y=
X-Received: by 2002:a05:622a:34a:b0:55e:638e:b464 with SMTP id d75a77b69052e-5603fe44ec4mr27209461cf.29.1797420873008;
        Wed, 16 Dec 2026 03:34:33 -0800 (PST)
X-Received: by 2002:a05:622a:34a:b0:55e:638e:b464 with SMTP id d75a77b69052e-5603fe44ec4mr27209021cf.29.1797420872321;
        Wed, 16 Dec 2026 03:34:32 -0800 (PST)
Received: from oss.qualcomm.com ([209.198.149.98])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb891csm115733105e9.3.2026.12.16.03.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:34:31 -0800 (PST)
Date: Wed, 16 Dec 2026 13:34:28 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Subject: Re: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
Message-ID: <hc5lq2u7d3neekqstmbnqazblzfvlilelbckelaaebg3lwagvl@pv3gm5aawppp>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
 <af6o6tmfr45oxt7zft3gdppcer2v27twsavpsgurp3e2z5nt2f@3va7vii2cwdy>
 <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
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
In-Reply-To: <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
X-Proofpoint-GUID: zyHwTtLkHHqI0ZXTL7MasAzgoDQBVa7w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXxuMhYYmFg7HY
 57/g0CumtjlO/ezaKLrcIiQ17UQVvpt1MaWJMuRmcpZT2WPhU1VKsZeWLWixv00znDEGcBLg4hg
 VhmHKYnSnFdxQD1LDZSaOUdfJ/15I4c=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b22774a cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=nW3Zyfb0vyv1VB91SdDDGA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=RinT45Mr5fC8sfKEf8IA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX1Vwogb5m+aAu
 DInqceUNAH8aZTwcKUNOY3h6gaqs/SEjMZBMK45RZaGZJBDjaSJDfeCD7ZI3lc+9gnePZ1mVE6M
 /5bm/V5oc9E11ztRFyVRe1LgGBtrs0WhBiySzyet4iwD7Bz3aBxXg2Gc3ypHAHgksHX3ACoBrVT
 aZFikZj1AZ+/gzgBIhxhZeAz//3ECuzs8VyKTM+X5xd1HkqJO2xkrnVFauNDfKUR5jLhE12gEZo
 PHAaMCyLyb2mBuhDQ3KMOfdwvHT6twU7BC+LY4up7UnUBEyEgVUz+hAkHWaRXPx2uoPuigxJfsg
 617qPQoefgFCgDBQ0K1S07VVdkMYsJd+TKkJMCN1NNjLEkHT6Hn5LC0iGG/oV955niZ8LiYEdgo
 5FC2UPjMjPaYsWRNfjcNyWurFA0DXxAoK5iTvSUtiWiu0aYsyz6TGqLfECV7ULa4jZy4fLcvnaY
 /yNku6HbetAVISI0LQA==
X-Proofpoint-ORIG-GUID: zyHwTtLkHHqI0ZXTL7MasAzgoDQBVa7w
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 26-12-16 10:07:39, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 08:37:02PM +0200, Abel Vesa wrote:
> > On 26-12-15 19:00:36, Akhil P Oommen wrote:
> > > From: Taniya Das <taniya.das@oss.qualcomm.com>
> > > 
> > > Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
> > > Kaanapali fallback compatible so the node is bound only by the
> > > Hawi-specific driver descriptor.
> > > 
> > > Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> > > Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> > > Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> > 
> > Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> > 
> 
> Commimt msg is not sufficient to justify broken bisectability and users
> of the DTS (including CURRENT user, so the branch where this is going to
> be applied). Please do not accept such compatible renames with such poor
> explanations.

Really, register layout difference doesn't warant this fix then?

Or do you want a better explanation than just "register layout
difference" ?
