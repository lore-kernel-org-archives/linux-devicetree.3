Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101976;
	b=5WXa0WexpSEvNjNk7WuoxWWw0tVx0x7CJ4PKh20R70MZpKf8nWmDnsxxeKGZwGRuj/CD
	 qhlwpThXvsGB/uQ2UUSTBXy0Lm18Lo09Tv0u7+vuqppIyi/iWJpOWHnIETl1f9Npu+O7j
	 Ckot+bPTBIvFfRJHUWvUW41m0z70VrceftffXZKACFO1uNO0CDdjw4OOEpKWXyo0hYP4B
	 zm9fkvVzG4DzoiozmIex/THlhjZ8nbouds2YyTkwlvflJ5Zp+Z1c4npfmWXwbNFpPLpEl
	 yfsGlz+AIuCv7fRBZMbV3W/ZldLA4C3/kT+ZXhlHcarZxdAGs4h7GPuJmVJVZqE69aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101976;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
	b=UwUibR+h8g2YIGbNG4avbH7gTjLRIxBu/tCESIm3SdeLAQBGFgvl75eEEq6exuPE1/G8
	 9IT27aewVBRFkBGYIfPpA5k0El9+9GNDnHM4XwaCJ6Eq+wDVer2QnuHqI8w01rt7bP0mD
	 /UL6DLAdgCNcCMcVNIFQTbtO63gYC0NVW5cNNAllbAfNTPCXaKf6lVFnmeKRpDL0g8NZm
	 GJO59vc0PqYG00uRtaM4VvknJ308YEQKO6Ciwf1SBBSmxMd6NeWgsFdWlvzodZIOxMYHa
	 11uPt0S7Bj5yNiPEsGIZDkZdjRk3TeB4b0/SxyFQHhkiqeijSrn+NfTNeOXHOS/1snw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Jy/Vi2Fi";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KzSd10cM;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73AA606A324
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73AA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Jy/Vi2Fi;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KzSd10cM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798101974;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
	b=Jy/Vi2FieMiIQ+j8FhcEX53k/j2ccA1X3w3g339Gdh0H+niVzZ6L/by3UOMfdJlMgmJjgX
	0h2vP48kyB9EyTcuv9aCIdqcvRHkYmqzZE2Bqjjp1SzU7uPIk+d4YZ/6pudUM/ZExDWaOW
	ujXpK8kJTLyA4qmDy+mLnVDxDYggXR8=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-9-1LinFR3jP2Gw7VzYY1zDSg-1; Thu, 24 Dec 2026 08:46:12 +0000
X-MC-Unique: 1LinFR3jP2Gw7VzYY1zDSg-1
X-Mimecast-MFC-AGG-ID: 1LinFR3jP2Gw7VzYY1zDSg_1798101971
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so22067085e9.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 00:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798101971; x=1798706771; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
        b=KzSd10cMA5nUKptXUIZ2HDVE1w+Rb4Y0m/P6VR5grBrYy/UAD0QNAr/mbEQjJVHXtE
         mpHYX/6ZmGihh6ViKGbTkG8PNA197OCSuwXdNMIxIf9YXqqIhEO262h574+sS2YYpjep
         HeuXQK9uy5+nvgDwa36YgZarvktTEDTkC515XzZjPr7iK8eWsQEok03OLEPcyNLacsUO
         d1gPf0FPjZguIGC3JsJBIgrgnSzzlh9TShqIaKVrmh3pGCUpb8uOZVpFTx6pEexvy4Ec
         VgPqMplnS5G7LLusx3iep/qu6HN5NtT9w1Wz9bSN7N7/9ciPixzbq49Ypu1fAWNBL4zr
         ekKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101971; x=1798706771;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
        b=Ur+l2BYZ+mT/AmTkT2SYPUPJ60Uib7fpy9N90VxDyS+G/haVW+W4tCaLIG9Q3msLkY
         rGFtrcgWOhetmhzHWxy5Ei2d+XowiqZeN61YTjj8zaaXKJfegIEz4qE/4rzPWdO1mMF/
         j4GA7L9qCRclUziCAd+r5B71fJ5GUMNg7QtJ8BzkT3dz5omu1QHKxYGeuXVzLdxGS5ri
         tNwg+xLP/GJBkq5EKWrZFGDZqrowGxcsu7Sc3sBFRBJNmZCpLpBsNGphLio5uSjd8Q5O
         8rZCbC0vuLh0mjlyR8ixUjZBcKeZDGiHf+45vTzbxw+BiwVdMH4xsk//5ipHLrIgNtNA
         EC4A==
X-Forwarded-Encrypted: i=1; AL+hErF8JQUZ+VU+Xrcu4bELELddr5RwLI2IlIlhuYRwdIqkMs8jQkFkjVqccarAu1bcem81DwqLdKbaSpuv@vger.kernel.org
X-Gm-Message-State: AB4q+uHxv7h1FllcpeF7HnGIhJZ7k3HO80IklcfcAbBHc3AwRftjWsLO
	+clQfltri22B5DvFfdlczouyJ3NB9QWKt8hwObQLlFL4YmyC5fpKE+kpQSj9DxAKkMsBnBDODON
	5Agx4VbxQVFToskiI46d+oi2gKxqY8utGE0CHmw+p+6AymzYRO23A2at8QKBKgeg=
X-Gm-Gg: AZFdTZe+DwX4V7yzn6OU3sum4ZMKTnFzQugIe/ElnNS2Mv1EQdsO/XD2BCcWtX5HuHp
	5jIp8kItws57M0t0JlVKNwle4iZWv0u4848OBWZb93Ra0iFqHY7htp5mvrsZ8qeOSjjWa9zDyZR
	xnqq7iU55kBDPVY8yC9yBsekUU+CvwK2tWRRqFjFGCDz61Hkfkj1p2ILlS0QPRy+dK2gaWMJ9RT
	suBWGSR5Eo75sH4WEmabVlmFNDpPp9d/z+eUndg9VKnvQrCTo38Vshyhdc0255fc/uhPdAV090L
	HF1KBLUKT+56lMI5P17OfwltSFe0JYFCVUjDmFZQoC/nboqEam9iL8SkYBOfKwZ2N3eGLcoPc/9
	V+EEhjpr6Y+dmLtH8u1QM5FywPnVZX0xrfhgganCfW94AHr0hZzUDmg==
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr146675505e9.20.1798101971358;
        Thu, 24 Dec 2026 00:46:11 -0800 (PST)
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr146675305e9.20.1798101970907;
        Thu, 24 Dec 2026 00:46:10 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm26556868f8f.42.2026.12.24.00.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:46:10 -0800 (PST)
Date: Thu, 24 Dec 2026 03:46:05 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	Sumit Semwal <sumits@kernel.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH v4 01/25] virtio: Add vendor-specific device ID
Message-ID: <20261224034535-mutt-send-email-mst@kernel.org>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>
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
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>

On Thu, Dec 24, 2026 at 11:27:01AM +0530, Jayant Shekhar wrote:
> Define VIRTIO_ID_VENDOR with the proposed device ID value 52 for generic
> vendor-specific VirtIO devices. This allows vendor-specific functions to
> share one VirtIO device ID and be distinguished using their vendor ID and
> platform description.
> 
> The value is proposed for VirtIO TC allocation and must not be merged
> until the ID is formally allocated. The DCP function driver should match
> the generic device ID together with Qualcomm vendor identification and
> the DT-described transport.
> 
> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

Right. This needs to wait a bit more.


> ---
>  include/uapi/linux/virtio_ids.h | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
> index f9056af0c622..9a8b6a6a03a4 100644
> --- a/include/uapi/linux/virtio_ids.h
> +++ b/include/uapi/linux/virtio_ids.h
> @@ -70,6 +70,7 @@
>  #define VIRTIO_ID_GPIO			41 /* virtio gpio */
>  #define VIRTIO_ID_SPI			45 /* virtio spi */
>  #define VIRTIO_ID_MEDIA			48 /* virtio media */
> +#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */
>  
>  /*
>   * Virtio Transitional IDs
> 
> -- 
> 2.43.0
