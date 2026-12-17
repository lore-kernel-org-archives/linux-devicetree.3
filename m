Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527678;
	b=mYdmTSW9Rg3/M+KS76j4PVRpSfmTj1ZzZCMY+rYMyGYPyu+Y5PDaPJCChVHltCFfHOvX
	 lZdaeXeNYEHkmv9TS0AEeJneZHagwiNh9ETtrITcjX1tGW9zY6f5L1kSg/7e7x+4H+ge6
	 a10SsZj+HwPsXsu2uHn9KeS5XGKVFbaIGyBc0jb2OK0uOnl+twoUXqFgXDEP2/6IyySCj
	 C4t92VxiCUTTLlqntvFPmxDTvsMwp4NCtCQczZYGkJmI/IvGC4qIXeI5/R022HeyBQGvK
	 pmZiKJ/Pb4TXhcR9zt6y5m+AlmQDEgF/G6IVAjblBxFyTrjXITmj1F1EMRd0yaoKiTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6CIGBI8ZSvnEviWWlsHOR/7wXDxQ2zRMi7V54ctenjw=;
	b=ucY+fmwwDxkyjopplnO94CmAmJRl1QitvAeV0EKmESR2vC00WaNDZoxLrNMCXSWMqLsj
	 DhwCUZCXtJVnV0EClESgNZrArostVUAkEkv+6Vlvp42Yiz3xKJ+8+lbHN0QlALOV653zb
	 6vTjLGJgw1ZTvmefwJp+Rc14l4L7rla31wRMUvq+bjDOIxLVyqOG/4obKik/JkCx8c2NV
	 cu10zvSWZT2DjiKji/Vaxk0DS7ckLXxrIZYz6Crz9hsSE7qeTCSd4nOn3ZlxQ4qoEYPEw
	 mBzHs3V60gbFOxjV3LUzEmgT/5vdGbkl4lqULEoPZS0i4zfXJgfD1dl86mdTEcpURdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WElacHBw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NX6w5lI5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F6A606A331
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66F6A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WElacHBw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NX6w5lI5
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8laF1169683
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:14:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=6CIGBI8ZSvnEviWWlsHOR/7w
	XDxQ2zRMi7V54ctenjw=; b=WElacHBw4RWwbi+AV6Zl70t5CBUXJaleg+R4jQ6m
	fBQ4uFFy8cRzhWS31ezQJ2zZY+q7pjFRPth0GVbIs6wI6d1/UEfyWF6pWs0zUFW3
	AQxTEVNiocSzO7pNNXpfsjyaNTs53Lb5UNyafbfdxdBD4a2gih0H269GNBwmsaK6
	ms+Z+O5svg1n2m36Ggtzaq+rPxZ6daCi4dI9agRj8RNVSYdvfaYDfB4hIWBugXZk
	mxslmXe99wlAPUv6bi+K3WFJe+93Z/bEa/w0p6xrqnyeO5T2AWqBpZmucMJiW6b1
	AvwIzR7jJ7HZ9nxJUobHQLeujaKUmC63k04I7khoXg4MWw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunskvd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:14:37 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a12a8e371bso168321241.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:14:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797527677; x=1798132477; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6CIGBI8ZSvnEviWWlsHOR/7wXDxQ2zRMi7V54ctenjw=;
        b=NX6w5lI5j+O3D/XyOcKMjukRLX2eUtSoKQWujE7uynYZM//ZogSXzsB/WdXNKAMqSj
         3cnZ4zwIFBtfk2Bxk6vSEP3WJSETS0oSQnqnhgYkE4D2KGKjZNdDCtQXGsTR3dIgKv9h
         XS52r9kApsyZJTIEEaM0Sh2jrQot145W8zMhKhfc6zZzDup5JyKzh2GD3HCkcQkpk1hE
         q5E3tKST5o+8Ez3Sa7C3fNGqz6wVBBuqqo697ygpl0O/LZuwggNCQHESAH0YFS3IqTQC
         Ln2663GGLzEAJmJoXJX83XPBMLpYA8J/HGlL/+CK1fIXOcgP20NNbE3zjxHfM2a4JeIX
         mKtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527677; x=1798132477;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6CIGBI8ZSvnEviWWlsHOR/7wXDxQ2zRMi7V54ctenjw=;
        b=lIO8xuqZk97F1ALCwLRclit34d3Fq7hjcqXqZ0UiJyjmz20W7SqrzJGa48t3XfjI2X
         E6U7KhGSdJitnib1tiRn7/OP82DXHKLwjM922H5/Wv3Bpf5uatXjn7/Dsif5gPT4HaWh
         UIaYubfLY1/7XdOZUZY58IqPwiIyZ1BkA3df1wnWi/Y3uvwR1hf37SonbLbjU0H4g2VP
         NDGdvxk6rbR9WESv3WkVoW4bVv/3JFOKCapqgaV2r/C9dHH2Ja8AhrEkyB8pp6zJuvGT
         8oB3bmMGnTkVb/+QYPEtIl4a1UnKT1LpkAwcss124hlHWrhwGsbS4hW584qVONBJPpfg
         8ZDQ==
X-Forwarded-Encrypted: i=1; AL+hErERkyaM3N9ulotzhJlbVUkXn889y2Phf5WB+wV5uQkbgGAVb4yuJS0vdLCe2iGn+Sy3frOu8lwG9EbS@vger.kernel.org
X-Gm-Message-State: AB4q+uFjwC6q3m12OjgFvI6s6RcAP9cLJxZz16Q1p9u5+x9Yxq54Uhdn
	snhEEM7WWWi4uXmW6y0RJ6OxAXEY347js2ZtbSdz+7FVSNd0NcdBymUMMiNIv1fU6dJ4ha0JuH9
	0IpXk2aeK4g2mqhFOt7hqSwte8ufXUmE0uht/bxosPD5coVn0g7QBPqiv4+miUx8h
X-Gm-Gg: AZFdTZdZgAMP3hRD5gBwdH2YK2X11QTZKE4a5dwL7NfnuFo59qMwBdUPgxWN3t/kBKd
	HKLJ8Rggs44GeXkhK1WWdrP3mOyS2Wyg+1orzO/S70WEaQii3/B7jzJxTjF81Jn0pzWpyJIOWE6
	mJkXQOrQtYRJnQTEVYRm7b5KKm+f4VKI7kstYTMaEgfScQZJ34BPdkEYcVKJB7dVbK+v6dQ2KVR
	acXAQyhd8AjeNJnoYdEeoG/2mxVGNSbF6Rw337ONuxTPGUNhMnns+yk7UIpa8x3nocGZfn8+9/3
	BpHLshcIRm3ubG0+iF+kOQigTZpWotgWZqWpGeqhE0B8q0ZHagkd9kWNHffSovEBxhSAgNpmijh
	wnwtZVH+PMckbrawrpbqECCJBHfzK5l15hPXw+tnC1VC2/gossDyqObEWvuHfPiNXtDIo5oIngD
	RWP7k5/v/bsOYlZgeclMnn8wBK1j6aZ1nBMfIcOllJpU/snW7UGKQlAxNJ8yoaBX45cpiZnBn0
X-Received: by 2002:a05:6102:160f:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dd6c35d5aamr1289665137.28.1797527676561;
        Thu, 17 Dec 2026 09:14:36 -0800 (PST)
X-Received: by 2002:a05:6102:160f:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dd6c35d5aamr1289618137.28.1797527675984;
        Thu, 17 Dec 2026 09:14:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c243sm1890826e87.49.2026.12.17.09.14.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:14:34 -0800 (PST)
Date: Thu, 17 Dec 2026 19:14:32 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
Message-ID: <zt3mw7jbke74tocjzylqgdkvbov5usmdumucll5a4d6p3edm4m@2dvfnuhb6mma>
References: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
 <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
 <904d5a6e-4426-4046-8062-fef9d50a613e@oss.qualcomm.com>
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
In-Reply-To: <904d5a6e-4426-4046-8062-fef9d50a613e@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfXzYm8UQY6scLQ
 fsHdNzSO1sUjiSmeneiaaZYNmA49Oy/iKBaRL93Xau0J3217ITvnCa1Dx8h5kgApR8oRqOqZ12O
 fwQhH/cz95zOVCxXPtg1NxoxsDs5tqI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX3M+ofXompWFI
 90mb3F52zvsRKiNadm0xPnyJIV4x5Y8olk6V7jvR3bVf1GPwa7bYjq9fltBhPhf63CcrJ9UqMCM
 CgJOoxu8FVSjObIHqxnkehEwl2HSrVArmAg0zmIQ5WFOK8P9tTBvMDYmEpmq0L55YmgNRWhPFoh
 NSBJMyfROGTmdTk4v1b4bt5Aoj1HAZsxR4sRAUIp3O4BtbWx+tygM1uMp36vudr/9xNIKTg9MZL
 5FsZXwFYJMrzVIiU+NzTs3IGmK/Xo5NSMcN9zu23Z7tDzddFQmpm6GUFRxycYbvMiMCVD7yi+YR
 xhGkyXwM+almOoXAGKl9OcuWzFVMAMJzQUkV2HZWZfkMRNDmstiO3qUgKNe7cDqmn+1PKJ2RYUC
 amUTXYTRxDb2jdkMOzZ1I0ri+A+OVzaSuB9orzVZZXilZsBHsVs8PZO7d0lhKo0Q9DMB7OrRC7A
 bD6accbjA4M+Jo0VusQ==
X-Proofpoint-GUID: a9NkTMH8Cq5HOrb_AJYyYFcGMM-jvSyI
X-Proofpoint-ORIG-GUID: a9NkTMH8Cq5HOrb_AJYyYFcGMM-jvSyI
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b24187d cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=sKsJ-oiULDWIsQfQewEA:9 a=CjuIK1q_8ugA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170068

On Thu, Dec 10, 2026 at 03:00:39PM +0100, Konrad Dybcio wrote:
> On 12/10/26 2:21 PM, Dmitry Baryshkov wrote:
> > The SLPI fastrpc node has a single compute bank with session ID 0 and
> > no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
> > That stream is owned by the hypervisor and only reaches memory assigned
> > to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
> > fault that resets the SoC.
> > 
> > The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
> > IDs 1-3, the same layout as later SoCs. Describe them instead.
> > 
> > This depends on the fastrpc driver placing SDM845 SLPI session buffers
> > in their session ID window.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> > Depends on patch 1 ("misc: fastrpc: Place SDM845 SLPI session buffers in
> > their SID window"). Please merge this only after it has landed.
> > ---
> >  arch/arm64/boot/dts/qcom/sdm845.dtsi | 17 +++++++++++++++--
> >  1 file changed, 15 insertions(+), 2 deletions(-)
> > 
> > diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
> > index 97897dd1ecf8..f08ec998da3f 100644
> > --- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
> > @@ -3525,9 +3525,22 @@ fastrpc {
> >  					#address-cells = <1>;
> >  					#size-cells = <0>;
> >  
> > -					compute-cb@0 {
> > +					compute-cb@1 {
> >  						compatible = "qcom,fastrpc-compute-cb";
> > -						reg = <0>;
> > +						reg = <1>;
> > +						iommus = <&apps_smmu 0x7a1 0x0>;
> 
> no dma-coherent?

No, SDM845 wasn't dma-coherent.

-- 
With best wishes
Dmitry
