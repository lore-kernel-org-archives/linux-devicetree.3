Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134370;
	b=F0PnzGzAbRsuxviIl+R+Wr0Cq96e1+/B+EvuGfV1BYuQUtq2OPOogzWpx1boW7BdUqCn
	 KWLDymUkzwtnxxjVRVEbCbPK9dIT+oxlcuqKh4EdSlLoDPhfphPS2++xuJ+hnf/bZahQf
	 Sk0GgW8uPy5PdCng/Ys69BxenBUieNgRD7WsXtlX0AawpehC0B+Z/XXkIVgVLaFKwWzxY
	 VYf05Z1f8aOztG1xneEVIr7cH1z50doU8cpklWEsA47oc4amiQH1TxY86sDmwa/u+9ZQv
	 tfL+hvqgJ+vEDAwls5K1RKtPq8iXRX0gdDpuQre1Irb71pUfpQHVPWDDj4JBjZ9KXhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=Jt6AdPm1RsISpUegc71KPzgrl3MkbefQHC0jBdbPTQ0=;
	b=ks6pPCH21rwVDcGxwhjG6fEPyeh5piRceCViXXUxpvgaObpetcqcj4EXCyQzfQEDfqOT
	 /RB0WKMrrrHNHNUEU/k+pCoCyEi4BA5LoJZdXhFQ8f8LXLn6tTsR0IzfPX1r+S4EdEPIs
	 3+tPMYtnrLc96WRUWYL/R6lrY6Psr/Dm8oz4akN3eYGUasQ7RDDHuNxNHvfZDG0qpWzlA
	 6prBkAWo1TDGG8TRms/RrIsrzaZbvtU6Ix/1iyGGkE5LowXCjWprFRyMjdaBCR7CHekD4
	 ZMq7rFEg/SHNvnmCXTkpjDsSLd1DkAGllL+DI7+EnyrufUc/oWM4wTdzRHPDusQTP3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Vgza1p9M;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCEF606A32A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 14:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACCEF606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Vgza1p9M
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c513a854320so948316266b.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796134368; x=1796739168; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Jt6AdPm1RsISpUegc71KPzgrl3MkbefQHC0jBdbPTQ0=;
        b=Vgza1p9MstlVyun1oiK+EjkXibQOv84vtYThxEgePQJNYvEOeDiFQzGtRQH0OAfFEC
         cSNwSfoYhNGjeQlkxY7Szn6D19BTry2IqKNi0mD4WJ+Wfip1lgoEk7XXraZRMvY51UKG
         V+xn9BGV1Qp1kBk4Q6MjwzFVjRo1y5J/JIG5S/9JOUYx9WnDd/1wYPKl8wAxxaDpX/zW
         YTp85Cgstq7KJysfZUIa0MNs5N76bQoHN9XTR0qbWa3yLg2xLszaR9oSAja1WtZYh0BZ
         L3Ax0sF6lWOdYRyTRHY5uB3h1QvLEJD3t6sk6KV7A+CeC/g0fniFFVvOXB3aQMTR6jHf
         HaVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134368; x=1796739168;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jt6AdPm1RsISpUegc71KPzgrl3MkbefQHC0jBdbPTQ0=;
        b=fzbAEWEhR+Ug9YGRWThxwT3GpshQqUhx8r1WekSCtbfdzQJiragmsK3pa9wGvTVdMs
         BFyusve5Pht/9qYhUVgCBL0dFHS97ceQrWEX4gjfM7JcmgbP7/k0Vb8ZgnN7G/Eww2xE
         rbkjhboFtAUUu1rZ00qBTmMqg/6AN+wBQ7KthQhx8hJRJ2K4NTiHoTir0b1oDgT63n5y
         OLA45EXMRXCaFmtHNwyCRi2NwcFb6ATOQKgRGuRujXSkU6YVzhH8fjQ5m7AXSoa6vr+W
         2/xe920ooCl0Dl6eF9eOdH5I+Tu+zm/bRwvsSOhesgVxHTiHnDAUWSwLEtvZaRX9+AoZ
         Us4w==
X-Forwarded-Encrypted: i=1; AL+hErHmrsE3vv+Jl9WQ0eXd2I2RYLgZQe6oe+erBscsT+0zd01v+85aoqP0sUNWLis7vp26I+vBA+BAwBa6@vger.kernel.org
X-Gm-Message-State: APuU4Z+hXyREKKEa3O8omJ6j3qPtdBUBRlG+JPvEsKijeGJyLWpiWUlY
	N9HYILXt5zAlfSerlixAUz2rfdM0DGil5Wfo1tSrjG9edZ0N40oqjS5EJApTNnoKwCE=
X-Gm-Gg: AZFdTZdjoQSWCEuwPqruqJweWmQkMMGh6tj12ekNvqwHRkf1A+92ZRffc44AvZWV55G
	ysosnSmsGVo3Y7JNPgaZuFMSEjqCnGmppVx6rXKQJyERnQb5IMfuYKAZUANGAryK10/Xk4geJvl
	jvJBs3gYfw6bfN47sTZInYxNwNN2BOLVbDf36gjLTpjx8lGsamr2103MbpdHOge1waFEAmssQGf
	j6KW2kUDmtpegVBIOkS786kyexBM3aqubdWlXjEC9F5s9p46c78JhOlF/cW5TRV97iJiBl6ytxJ
	UhKxO8gnqSDewPolCbuOSzTVqK5xaFQguSuGiKMZwlVYJv1LKbEL82i6Sh/qYRWYzbwjJx1HdYP
	ihn68ZKFRF1G5qshWQwiXOgPvefdTSgYfB64DUZfk4XcsC8d+1m8HCXQsa7zd1QH+53CE9J07SD
	SUaf9GkWIhia64UhFuIMQuoHBOIs+IhYRS27txYmR+IzCFPyZxIp3ZBJoJ4u48yZTC8bNCAqOEn
	Tg1kaXYcymJwiF6RUPXrFJ3SYnnpQwFPiYxXZ1H9Bvp32SGMsloH3pgl6jOfSUQvVY9BxTRwagK
	Sm6BzqQsGlYOLKl2Nzfy0ishfvLTbDgQoHJbrGcc/mMcsgcyqcBE87JYYYYhPIvfWJrqtnNeWfZ
	z22K/UUvziJjuD6HKJzo=
X-Received: by 2002:a17:907:a4ca:b0:c51:8e40:2ca with SMTP id a640c23a62f3a-c518e400426mr2103827966b.27.1796134367932;
        Tue, 01 Dec 2026 06:12:47 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdee82sm1121809766b.66.2026.12.01.06.12.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:12:47 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:12:47 +0100
Message-Id: <DN9GHT5KJS0R.D0WUTECZH2Z7@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Petr Vorel" <pvorel@suse.cz>, <devicetree@vger.kernel.org>
Cc: <linux-arm-msm@vger.kernel.org>, "Luca Weiss"
 <luca.weiss@fairphone.com>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Rob Herring" <robh@kernel.org>, "Sreeshankar K"
 <sreeshankar0910@gmail.com>
Subject: Re: [PATCH 1/1] dt-bindings: clock: qcom: Mention also SM7225
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261201140746.69096-1-pvorel@suse.cz>
In-Reply-To: <20261201140746.69096-1-pvorel@suse.cz>

Hi Petr,

On Tue Dec 1, 2026 at 3:07 PM CET, Petr Vorel wrote:
> SM6350 GCC clock bindings are used also for SM7225. Document that.

SM6350 and SM7225 are both the Bitra SoC, just two slight variations of
it (clock rates mostly/only?).

In my opinion, there's no need for this, but I let the dt maintainers
comment.

But in any case, this is not the only "sm6350" dt-bindings file:

Documentation/devicetree/bindings/clock/qcom,dispcc-sm6350.yaml
Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
Documentation/devicetree/bindings/clock/qcom,sm6350-camcc.yaml
Documentation/devicetree/bindings/display/msm/qcom,sm6350-mdss.yaml
Documentation/devicetree/bindings/interconnect/qcom,sm6350-rpmh.yaml
Documentation/devicetree/bindings/media/qcom,sm6350-camss.yaml
Documentation/devicetree/bindings/pinctrl/qcom,sm6350-lpass-lpi-pinctrl.yam=
l
Documentation/devicetree/bindings/pinctrl/qcom,sm6350-tlmm.yaml
Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml

Regards
Luca

>
> Follow-up: 134283324d404 ("arm64: dts: qcom: Add SM7225 device tree")
> Signed-off-by: Petr Vorel <pvorel@suse.cz>
> ---
>  Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml=
 b/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
> index 098a108b81234..faf41a1fcab65 100644
> --- a/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
> +++ b/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
> @@ -4,7 +4,7 @@
>  $id: http://devicetree.org/schemas/clock/qcom,gcc-sm6350.yaml#
>  $schema: http://devicetree.org/meta-schemas/core.yaml#
> =20
> -title: Qualcomm Global Clock & Reset Controller on SM6350
> +title: Qualcomm Global Clock & Reset Controller on SM6350 and SM7225
> =20
>  maintainers:
>    - Konrad Dybcio <konradybcio@kernel.org>


